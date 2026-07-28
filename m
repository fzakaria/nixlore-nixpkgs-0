From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gladtex: unstable-2023-01-22->4.0
Date: Tue, 28 Jul 2026 01:04:13 +0000
Message-ID: <546510.patch.0e536da5e15d@nixpkgs.nixlore.dev>
In-Reply-To: <546510@nixpkgs.nixlore.dev>
References: <546510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546510/commits/0e536da5e15dc606f6981edce6397e30dc553729
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gladtex/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gl/gladtex/package.nix b/pkgs/by-name/gl/gladtex/package.nix
index 757bb8998074..f6741469777d 100644
--- a/pkgs/by-name/gl/gladtex/package.nix
+++ b/pkgs/by-name/gl/gladtex/package.nix
@@ -4,16 +4,16 @@
   python3Packages,
 }:
 
-python3Packages.buildPythonPackage {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gladtex";
-  version = "unstable-2023-01-22";
+  version = "4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "humenda";
     repo = "GladTeX";
-    rev = "f84e63836622ff1325dfddc7c5649f11a795afa0";
-    sha256 = "sha256-B5sNEmLO4iIJRDgcPhr9LFKV77dPJws8ITNz4R+FE08=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-z8DZxQRLibEHdMAR8S4Gz1rwBqXXwkd25scUNbBHs2g=";
   };
 
   build-system = with python3Packages; [
@@ -28,4 +28,4 @@ python3Packages.buildPythonPackage {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ pentane ];
   };
-}
+})
