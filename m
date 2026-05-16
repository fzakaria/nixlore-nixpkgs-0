From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remarkable-mouse: unstable-2024-02-23 -> 7.2.0
Date: Sat, 16 May 2026 20:22:09 +0000
Message-ID: <521083.patch.88b00257b019@nixpkgs.nixlore.dev>
In-Reply-To: <521083@nixpkgs.nixlore.dev>
References: <521083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521083/commits/88b00257b0197682aaa9857cb06bc92706e023a3
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remarkable-mouse/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/re/remarkable-mouse/package.nix b/pkgs/by-name/re/remarkable-mouse/package.nix
index f446cac8c610..ad90da564f0a 100644
--- a/pkgs/by-name/re/remarkable-mouse/package.nix
+++ b/pkgs/by-name/re/remarkable-mouse/package.nix
@@ -4,21 +4,25 @@
   fetchFromGitHub,
 }:
 
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "remarkable-mouse";
-  version = "unstable-2024-02-23";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "Evidlo";
     repo = "remarkable_mouse";
-    rev = "05142ef37a8b3f9e350156a14c2dec6844ed0ea8";
-    hash = "sha256-0X/7SIfSnlEL98fxJBAYrHAkRmdtymqA7xBmVoa5VIw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/p+Vg5SzyIH2m0OWthKQ3xgV1KJlAlr1M0bdIi8O2Po=";
   };
 
+  __structuredAttrs = true;
+
   pyproject = true;
-  build-system = with python3Packages; [ setuptools ];
+  build-system = with python3Packages; [
+    hatchling
+  ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     screeninfo
     paramiko
     pynput
@@ -33,7 +37,8 @@ python3Packages.buildPythonApplication {
   meta = {
     description = "Program to use a reMarkable as a graphics tablet";
     homepage = "https://github.com/evidlo/remarkable_mouse";
+    changelog = "https://github.com/Evidlo/remarkable_mouse/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.nickhu ];
   };
-}
+})
