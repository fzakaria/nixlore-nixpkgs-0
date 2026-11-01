From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcelog: migrate package with custom argument to by-name
Date: Sun, 01 Nov 2026 21:37:02 +0000
Message-ID: <581949.patch.2d8a5cc359e5@nixpkgs.nixlore.dev>
In-Reply-To: <581949@nixpkgs.nixlore.dev>
References: <581949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581949/commits/2d8a5cc359e5fd52be6db5ac927d866a7bc3e988
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcelog/package.nix        | 62 +++++++++++++++++++++++
 pkgs/os-specific/linux/mcelog/default.nix | 62 -----------------------
 pkgs/top-level/all-packages.nix           |  4 --
 3 files changed, 62 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/mc/mcelog/package.nix
 delete mode 100644 pkgs/os-specific/linux/mcelog/default.nix

diff --git a/pkgs/by-name/mc/mcelog/package.nix b/pkgs/by-name/mc/mcelog/package.nix
new file mode 100644
index 000000000000..ecc4a5b8b112
--- /dev/null
+++ b/pkgs/by-name/mc/mcelog/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  util-linuxMinimal,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mcelog";
+  version = "213";
+
+  src = fetchFromGitHub {
+    owner = "andikleen";
+    repo = "mcelog";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-T+14d/93AKZs0a5VQLrj2xdXzuzTnA5LxlFtbXTnuhY=";
+  };
+
+  postPatch = ''
+    patchShebangs .
+    for i in mcelog.conf paths.h; do
+      substituteInPlace $i --replace-fail "/etc" "$out/etc"
+    done
+    touch mcelog.conf.5 # avoid regeneration requiring Python
+
+    substituteInPlace Makefile --replace-fail '"unknown"' '"${finalAttrs.version}"'
+
+    for i in triggers/*; do
+      substituteInPlace $i --replace-fail 'logger' '${util-linuxMinimal}/bin/logger'
+    done
+  '';
+
+  enableParallelBuilding = true;
+
+  installFlags = [
+    "DESTDIR=$(out)"
+    "prefix="
+    "DOCDIR=/share/doc"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/lib/systemd/system
+    substitute mcelog.service $out/lib/systemd/system/mcelog.service \
+      --replace-fail "/usr/sbin" "$out/bin"
+  '';
+
+  meta = {
+    description = "Log x86 machine checks: memory, IO, and CPU hardware errors";
+    mainProgram = "mcelog";
+    longDescription = ''
+      The mcelog daemon accounts memory and some other errors in various ways
+      on modern x86 Linux systems. The daemon can be queried and/or execute
+      triggers when configurable error thresholds are exceeded. This is used to
+      implement a range of automatic predictive failure analysis algorithms,
+      including bad page offlining and automatic cache error handling. All
+      errors are logged to /var/log/mcelog or syslog or the journal.
+    '';
+    homepage = "http://mcelog.org/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/os-specific/linux/mcelog/default.nix b/pkgs/os-specific/linux/mcelog/default.nix
deleted file mode 100644
index d332a3b11ab8..000000000000
--- a/pkgs/os-specific/linux/mcelog/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  util-linux,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mcelog";
-  version = "213";
-
-  src = fetchFromGitHub {
-    owner = "andikleen";
-    repo = "mcelog";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-T+14d/93AKZs0a5VQLrj2xdXzuzTnA5LxlFtbXTnuhY=";
-  };
-
-  postPatch = ''
-    patchShebangs .
-    for i in mcelog.conf paths.h; do
-      substituteInPlace $i --replace-fail "/etc" "$out/etc"
-    done
-    touch mcelog.conf.5 # avoid regeneration requiring Python
-
-    substituteInPlace Makefile --replace-fail '"unknown"' '"${finalAttrs.version}"'
-
-    for i in triggers/*; do
-      substituteInPlace $i --replace-fail 'logger' '${util-linux}/bin/logger'
-    done
-  '';
-
-  enableParallelBuilding = true;
-
-  installFlags = [
-    "DESTDIR=$(out)"
-    "prefix="
-    "DOCDIR=/share/doc"
-  ];
-
-  postInstall = ''
-    mkdir -p $out/lib/systemd/system
-    substitute mcelog.service $out/lib/systemd/system/mcelog.service \
-      --replace-fail "/usr/sbin" "$out/bin"
-  '';
-
-  meta = {
-    description = "Log x86 machine checks: memory, IO, and CPU hardware errors";
-    mainProgram = "mcelog";
-    longDescription = ''
-      The mcelog daemon accounts memory and some other errors in various ways
-      on modern x86 Linux systems. The daemon can be queried and/or execute
-      triggers when configurable error thresholds are exceeded. This is used to
-      implement a range of automatic predictive failure analysis algorithms,
-      including bad page offlining and automatic cache error handling. All
-      errors are logged to /var/log/mcelog or syslog or the journal.
-    '';
-    homepage = "http://mcelog.org/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0980a7c08dc5..c85f3aaa79c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1636,10 +1636,6 @@ with pkgs;
 
   xmlsort = perlPackages.XMLFilterSort;
 
-  mcelog = callPackage ../os-specific/linux/mcelog {
-    util-linux = util-linuxMinimal;
-  };
-
   asciidoc-full = asciidoc.override {
     enableStandardFeatures = true;
   };
