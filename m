From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] radian: 0.6.15 -> 0.7.1
Date: Fri, 16 Oct 2026 06:11:58 +0000
Message-ID: <574718.patch.8ee8855c82af@nixpkgs.nixlore.dev>
In-Reply-To: <574718@nixpkgs.nixlore.dev>
References: <574718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574718/commits/8ee8855c82af150c6b7d81e491b61fc439cc40ae
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radian/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/radian/package.nix b/pkgs/by-name/ra/radian/package.nix
index 6f7e0a4e7bcd..5f3e8649fb2d 100644
--- a/pkgs/by-name/ra/radian/package.nix
+++ b/pkgs/by-name/ra/radian/package.nix
@@ -10,14 +10,16 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "radian";
-  version = "0.6.15";
+  version = "0.7.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "randy3k";
     repo = "radian";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9dpLQ3QRppvwOw4THASfF8kCkIVZmWLALLRwy1LRPiE=";
+    hash = "sha256-M7NyL0arkM9VNnOf65Dt3ITWCmiwmXWwLGXc0/Td+iw=";
   };
 
   build-system = with python3Packages; [
@@ -54,6 +56,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
       writableTmpDirAsHomeHook
     ];
 
+  checkInputs = [ rPackages.renv ];
+
   makeWrapperArgs = [
     "--set"
     "R_HOME"
