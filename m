From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devpi-server: 6.19.1 -> 6.19.2
Date: Wed, 18 Mar 2026 18:59:48 +0000
Message-ID: <501104.patch.9b8a7dc8e30d@nixpkgs.nixlore.dev>
In-Reply-To: <501104@nixpkgs.nixlore.dev>
References: <501104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501104/commits/9b8a7dc8e30da5820d85b07c132cbfa9c8547bd1
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devpi-server/unwrapped.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/devpi-server/unwrapped.nix b/pkgs/by-name/de/devpi-server/unwrapped.nix
index d42ef6a3766d..4e49c2407af4 100644
--- a/pkgs/by-name/de/devpi-server/unwrapped.nix
+++ b/pkgs/by-name/de/devpi-server/unwrapped.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
+  versionCheckHook,
 
   # build-system
   setuptools,
@@ -15,6 +16,7 @@
   httpx,
   itsdangerous,
   packaging,
+  packaging-legacy,
   passlib,
   platformdirs,
   pluggy,
@@ -27,7 +29,6 @@
   # tests
   beautifulsoup4,
   nginx,
-  packaging-legacy,
   pytest-asyncio,
   pytestCheckHook,
   webtest,
@@ -41,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "devpi-server";
-  version = "6.19.1";
+  version = "6.19.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "devpi";
     repo = "devpi";
     tag = "server-${finalAttrs.version}";
-    hash = "sha256-YFY2iLnORzFxnfGYU2kCpJL8CZi+lALIkL1bRpfd4NE=";
+    hash = "sha256-rAku3oHcmzFNA/MP/64382gCTgqopwjjy4S4HTEFZiY=";
   };
 
   postPatch = ''
@@ -71,6 +72,7 @@ buildPythonPackage (finalAttrs: {
     httpx
     itsdangerous
     packaging
+    packaging-legacy
     passlib
     platformdirs
     pluggy
@@ -83,10 +85,11 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ passlib.optional-dependencies.argon2;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   nativeCheckInputs = [
     beautifulsoup4
     nginx
-    packaging-legacy
     pytest-asyncio
     pytestCheckHook
     webtest
@@ -141,5 +144,6 @@ buildPythonPackage (finalAttrs: {
       confus
       makefu
     ];
+    mainProgram = "devpi-server";
   };
 })
