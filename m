From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] setools: use finalAttrs
Date: Sun, 01 Feb 2026 03:03:39 +0000
Message-ID: <485821.patch.58beeecb0665@nixpkgs.nixlore.dev>
In-Reply-To: <485821@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821/commits/58beeecb06655749fb9003edfac388f4ce4a6fcf
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/setools/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/setools/package.nix b/pkgs/by-name/se/setools/package.nix
index 0d769f3882b5..8fa713e48bca 100644
--- a/pkgs/by-name/se/setools/package.nix
+++ b/pkgs/by-name/se/setools/package.nix
@@ -8,7 +8,7 @@
   withGraphics ? false,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "setools";
   version = "4.6.0";
   pyproject = true;
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "SELinuxProject";
     repo = "setools";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-UZisEbHx3zO92gmRQSYsI8TmY9MjCP7AWNAESYklAkk=";
   };
 
@@ -60,7 +60,7 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "SELinux Policy Analysis Tools";
     homepage = "https://github.com/SELinuxProject/setools";
-    changelog = "https://github.com/SELinuxProject/setools/blob/${version}/ChangeLog";
+    changelog = "https://github.com/SELinuxProject/setools/blob/${finalAttrs.version}/ChangeLog";
     license = with lib.licenses; [
       gpl2Only
       lgpl21Plus
@@ -68,4 +68,4 @@ python3Packages.buildPythonApplication rec {
     maintainers = [ ];
     platforms = lib.platforms.linux;
   };
-}
+})
