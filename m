From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snagboot: 2.4 -> 2.6.1
Date: Sat, 16 May 2026 02:27:13 +0000
Message-ID: <520699.patch.a2ebff14f417@nixpkgs.nixlore.dev>
In-Reply-To: <520699@nixpkgs.nixlore.dev>
References: <520699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520699/commits/a2ebff14f4178dc77c871d87e2986a02311eba75
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add pyfatfs to runtime dependencies (new upstream requirement).

Changelog: https://github.com/bootlin/snagboot/blob/v2.6.1/CHANGELOG.md
---
 pkgs/by-name/sn/snagboot/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sn/snagboot/package.nix b/pkgs/by-name/sn/snagboot/package.nix
index 19b935f1787e..8525123c8dd1 100644
--- a/pkgs/by-name/sn/snagboot/package.nix
+++ b/pkgs/by-name/sn/snagboot/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "snagboot";
-  version = "2.4";
+  version = "2.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bootlin";
     repo = "snagboot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZjN4k5prOoEdAT4z37XiHdnUgLsz3zeR3+0zxY+2420=";
+    hash = "sha256-FOFvRzYk25M2P2T9TLRrhJDMyIe9troJ2DAP0at3aNY=";
   };
 
   build-system = with python3Packages; [
@@ -39,18 +39,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pyserial
     tftpy
     crccheck
+    kivy
     libfdt
     # swig
     packaging
+    pyfatfs
     xmodem
   ];
 
   pythonRelaxDeps = [ "pylibfdt" ];
 
-  optional-dependencies = with python3Packages; {
-    gui = [ kivy ];
-  };
-
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     rules="src/snagrecover/50-snagboot.rules"
     if [ ! -f "$rules" ]; then
