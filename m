From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] procps{,-ng}: migrate package and wrapper to by-name
Date: Sat, 28 Nov 2026 19:11:42 +0000
Message-ID: <594678.patch.abc4d7fe3cf2@nixpkgs.nixlore.dev>
In-Reply-To: <594678@nixpkgs.nixlore.dev>
References: <594678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594678/commits/abc4d7fe3cf251bb306b0ccb2b1167300413c037
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 4
(cherry picked from commit 49181c60a7e39edf1717d31acb3baf111636730c)
---
 pkgs/by-name/pr/procps-ng/package.nix        | 91 ++++++++++++++++++++
 pkgs/by-name/pr/procps/package.nix           | 17 ++++
 pkgs/os-specific/linux/procps-ng/default.nix | 91 --------------------
 pkgs/top-level/all-packages.nix              |  8 --
 pkgs/top-level/unixtools.nix                 |  6 +-
 5 files changed, 111 insertions(+), 102 deletions(-)
 create mode 100644 pkgs/by-name/pr/procps-ng/package.nix
 create mode 100644 pkgs/by-name/pr/procps/package.nix
 delete mode 100644 pkgs/os-specific/linux/procps-ng/default.nix

diff --git a/pkgs/by-name/pr/procps-ng/package.nix b/pkgs/by-name/pr/procps-ng/package.nix
new file mode 100644
index 000000000000..78374bdbbfb1
--- /dev/null
+++ b/pkgs/by-name/pr/procps-ng/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ncurses,
+  pkg-config,
+  autoreconfHook,
+
+  # `ps` with systemd support is able to properly report different
+  # attributes like unit name, so we want to have it on linux.
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemdLibs,
+
+  # procps is mostly Linux-only. Most commands require a running Linux
+  # system (or very similar like that found in Cygwin). The one
+  # exception is ‘watch’ which is portable enough to run on pretty much
+  # any UNIX-compatible system.
+  watchOnly ? !(stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isCygwin),
+
+  binlore,
+  procps,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "procps";
+  version = "4.0.7";
+
+  # The project's releases are on SF, but git repo on gitlab.
+  src = fetchurl {
+    url = "mirror://sourceforge/procps-ng/procps-ng-${finalAttrs.version}.tar.xz";
+    hash = "sha256-nSAh9HpFAcZnhiyZQqktGVNpSyHRG80XAug+tZTj1n0=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+    "dev"
+  ]
+  ++ lib.optionals (!watchOnly) [
+    "doc"
+  ];
+
+  buildInputs = [ ncurses ] ++ lib.optionals withSystemd [ systemdLibs ];
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
+  makeFlags = [ "usrbin_execdir=$(out)/bin" ] ++ lib.optionals watchOnly [ "src/watch" ];
+
+  enableParallelBuilding = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Too red; 8bit support for fixing https://github.com/NixOS/nixpkgs/issues/275220
+  configureFlags = [
+    "--disable-modern-top"
+    "--enable-watch8bit"
+  ]
+  ++ lib.optionals withSystemd [ "--with-systemd" ]
+  ++ lib.optionals (!stdenv.hostPlatform.isLinux) [ "--disable-pidwait" ] # Requires (Linux-only) `pidfd_open`
+  ++ lib.optionals stdenv.hostPlatform.isMusl [ "--disable-w" ]
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "ac_cv_func_malloc_0_nonnull=yes"
+    "ac_cv_func_realloc_0_nonnull=yes"
+  ];
+
+  installPhase = lib.optionalString watchOnly ''
+    runHook preInstall
+
+    install -m 0755 -D src/watch $out/bin/watch
+    install -m 0644 -D man/watch.1 $out/share/man/man1/watch.1
+
+    runHook postInstall
+  '';
+
+  # no obvious exec in documented arguments; haven't trawled source
+  # to figure out what exec binlore hits on
+  passthru.binlore.out = binlore.synthesize procps ''
+    execer cannot bin/{ps,top,free}
+  '';
+
+  meta = {
+    homepage = "https://gitlab.com/procps-ng/procps";
+    description = "Utilities that give information about processes using the /proc filesystem";
+    priority = 11; # less than coreutils, which also provides "kill" and "uptime"
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ mdaniels5757 ];
+  };
+})
diff --git a/pkgs/by-name/pr/procps/package.nix b/pkgs/by-name/pr/procps/package.nix
new file mode 100644
index 000000000000..93d6d9c674b6
--- /dev/null
+++ b/pkgs/by-name/pr/procps/package.nix
@@ -0,0 +1,17 @@
+{
+  stdenv,
+  unixtools,
+  procps-ng,
+  withSystemd ? null,
+}:
+
+let
+  linuxProcps =
+    if withSystemd != null then procps-ng.override { inherit withSystemd; } else procps-ng;
+in
+# some platforms refer back to this from unixtools, so this is needed to
+# break the cycle
+if stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isCygwin then
+  linuxProcps
+else
+  unixtools.procps
diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
deleted file mode 100644
index 78374bdbbfb1..000000000000
--- a/pkgs/os-specific/linux/procps-ng/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ncurses,
-  pkg-config,
-  autoreconfHook,
-
-  # `ps` with systemd support is able to properly report different
-  # attributes like unit name, so we want to have it on linux.
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
-  systemdLibs,
-
-  # procps is mostly Linux-only. Most commands require a running Linux
-  # system (or very similar like that found in Cygwin). The one
-  # exception is ‘watch’ which is portable enough to run on pretty much
-  # any UNIX-compatible system.
-  watchOnly ? !(stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isCygwin),
-
-  binlore,
-  procps,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "procps";
-  version = "4.0.7";
-
-  # The project's releases are on SF, but git repo on gitlab.
-  src = fetchurl {
-    url = "mirror://sourceforge/procps-ng/procps-ng-${finalAttrs.version}.tar.xz";
-    hash = "sha256-nSAh9HpFAcZnhiyZQqktGVNpSyHRG80XAug+tZTj1n0=";
-  };
-
-  outputs = [
-    "out"
-    "man"
-    "dev"
-  ]
-  ++ lib.optionals (!watchOnly) [
-    "doc"
-  ];
-
-  buildInputs = [ ncurses ] ++ lib.optionals withSystemd [ systemdLibs ];
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-  ];
-
-  makeFlags = [ "usrbin_execdir=$(out)/bin" ] ++ lib.optionals watchOnly [ "src/watch" ];
-
-  enableParallelBuilding = true;
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  # Too red; 8bit support for fixing https://github.com/NixOS/nixpkgs/issues/275220
-  configureFlags = [
-    "--disable-modern-top"
-    "--enable-watch8bit"
-  ]
-  ++ lib.optionals withSystemd [ "--with-systemd" ]
-  ++ lib.optionals (!stdenv.hostPlatform.isLinux) [ "--disable-pidwait" ] # Requires (Linux-only) `pidfd_open`
-  ++ lib.optionals stdenv.hostPlatform.isMusl [ "--disable-w" ]
-  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "ac_cv_func_malloc_0_nonnull=yes"
-    "ac_cv_func_realloc_0_nonnull=yes"
-  ];
-
-  installPhase = lib.optionalString watchOnly ''
-    runHook preInstall
-
-    install -m 0755 -D src/watch $out/bin/watch
-    install -m 0644 -D man/watch.1 $out/share/man/man1/watch.1
-
-    runHook postInstall
-  '';
-
-  # no obvious exec in documented arguments; haven't trawled source
-  # to figure out what exec binlore hits on
-  passthru.binlore.out = binlore.synthesize procps ''
-    execer cannot bin/{ps,top,free}
-  '';
-
-  meta = {
-    homepage = "https://gitlab.com/procps-ng/procps";
-    description = "Utilities that give information about processes using the /proc filesystem";
-    priority = 11; # less than coreutils, which also provides "kill" and "uptime"
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ mdaniels5757 ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5f90d1dce2e..854a93e965c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7215,14 +7215,6 @@ with pkgs;
 
   # pam_bioapi ( see http://www.thinkwiki.org/wiki/How_to_enable_the_fingerprint_reader )
 
-  procps =
-    # some platforms refer back to this from unixtools, so this is needed to
-    # break the cycle
-    if stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isCygwin then
-      callPackage ../os-specific/linux/procps-ng { }
-    else
-      unixtools.procps;
-
   qemu_kvm = lowPrio (qemu.override { hostCpuOnly = true; });
   qemu_full = lowPrio (
     qemu.override {
diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index 46c177d97b2f..bf37bbf047e6 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -253,9 +253,9 @@ let
 
       # watch is the only command from procps that builds currently on
       # Darwin/FreeBSD. Unfortunately no other implementations exist currently!
-      darwin = pkgs.callPackage ../os-specific/linux/procps-ng { };
-      freebsd = pkgs.callPackage ../os-specific/linux/procps-ng { };
-      openbsd = pkgs.callPackage ../os-specific/linux/procps-ng { };
+      darwin = pkgs.callPackage ../by-name/pr/procps-ng/package.nix { };
+      freebsd = pkgs.callPackage ../by-name/pr/procps-ng/package.nix { };
+      openbsd = pkgs.callPackage ../by-name/pr/procps-ng/package.nix { };
     };
     write = {
       linux = pkgs.util-linux;
