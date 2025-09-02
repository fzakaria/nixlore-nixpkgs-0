From: "Qyriad" <qyriad@qyriad.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sddm: install man pages
Date: Tue, 02 Sep 2025 14:21:30 +0000
Message-ID: <439572.patch.22ca9a2140c7@nixpkgs.nixlore.dev>
In-Reply-To: <439572@nixpkgs.nixlore.dev>
References: <439572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439572/commits/22ca9a2140c732e42f6937f2258c2cc97fe89ec2
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/display-managers/sddm/default.nix   | 5 ++++-
 pkgs/applications/display-managers/sddm/unwrapped.nix | 8 ++++++++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
index 902d0e38d62a..7ee30e5a77ac 100644
--- a/pkgs/applications/display-managers/sddm/default.nix
+++ b/pkgs/applications/display-managers/sddm/default.nix
@@ -12,7 +12,7 @@
 }:
 runCommand "sddm-wrapped"
   {
-    inherit (unwrapped) version;
+    inherit (unwrapped) version outputs;
 
     buildInputs =
       unwrapped.buildInputs
@@ -45,4 +45,7 @@ runCommand "sddm-wrapped"
     for i in bin/*; do
       makeQtWrapper ${unwrapped}/$i $out/$i --set SDDM_GREETER_DIR $out/bin
     done
+
+    mkdir -p $man
+    ln -s ${lib.getMan unwrapped}/* $man/
   ''
diff --git a/pkgs/applications/display-managers/sddm/unwrapped.nix b/pkgs/applications/display-managers/sddm/unwrapped.nix
index 1081289b5583..15378ed16949 100644
--- a/pkgs/applications/display-managers/sddm/unwrapped.nix
+++ b/pkgs/applications/display-managers/sddm/unwrapped.nix
@@ -14,6 +14,7 @@
   systemd,
   xkeyboardconfig,
   nixosTests,
+  docutils,
 }:
 let
   isQt6 = lib.versions.major qtbase.version == "6";
@@ -29,6 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-r5mnEWham2WnoEqRh5tBj/6rn5mN62ENOCmsLv2Ht+w=";
   };
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   patches = [
     ./greeter-path.patch
     ./sddm-ignore-config-mtime.patch
@@ -44,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
     qttools
+    docutils
   ];
 
   buildInputs = [
@@ -61,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_WITH_QT6" isQt6)
+    (lib.cmakeBool "BUILD_MAN_PAGES" true)
     "-DCONFIG_FILE=/etc/sddm.conf"
     "-DCONFIG_DIR=/etc/sddm.conf.d"
 
