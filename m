From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcelog: migrate to by-name
Date: Mon, 09 Mar 2026 21:18:32 +0000
Message-ID: <498357.patch.c52064634388@nixpkgs.nixlore.dev>
In-Reply-To: <498357@nixpkgs.nixlore.dev>
References: <498357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498357/commits/c52064634388e6bc7cc1cec3b40190467cdc6739
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcelog/package.nix        | 66 +++++++++++++++++++++++
 pkgs/os-specific/linux/mcelog/default.nix | 62 ---------------------
 pkgs/top-level/all-packages.nix           |  4 --
 3 files changed, 66 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/mc/mcelog/package.nix
 delete mode 100644 pkgs/os-specific/linux/mcelog/default.nix

diff --git a/pkgs/by-name/mc/mcelog/package.nix b/pkgs/by-name/mc/mcelog/package.nix
new file mode 100644
index 000000000000..1e2f9ee027cd
--- /dev/null
+++ b/pkgs/by-name/mc/mcelog/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  util-linuxMinimal,
+}:
+
+let
+  util-linux = util-linuxMinimal;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mcelog";
+  version = "212";
+
+  src = fetchFromGitHub {
+    owner = "andikleen";
+    repo = "mcelog";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5nsaL0WYsFo8Lqt2pPBcuAokF/2+veCOxaF7AmFjRNo=";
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
+      substituteInPlace $i --replace-fail 'logger' '${util-linux}/bin/logger'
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
index 6822d23d9fae..000000000000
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
-  version = "212";
-
-  src = fetchFromGitHub {
-    owner = "andikleen";
-    repo = "mcelog";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-5nsaL0WYsFo8Lqt2pPBcuAokF/2+veCOxaF7AmFjRNo=";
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
index 00c7d1d8dc99..2a3df9c33e19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1705,10 +1705,6 @@ with pkgs;
 
   xmlsort = perlPackages.XMLFilterSort;
 
-  mcelog = callPackage ../os-specific/linux/mcelog {
-    util-linux = util-linuxMinimal;
-  };
-
   asciidoc-full = asciidoc.override {
     enableStandardFeatures = true;
   };
