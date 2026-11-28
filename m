From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.youless-api: migrate to finalAttrs
Date: Sat, 28 Nov 2026 09:50:38 +0000
Message-ID: <594523.patch.c4b130fc03c7@nixpkgs.nixlore.dev>
In-Reply-To: <594523@nixpkgs.nixlore.dev>
References: <594523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594523/commits/c4b130fc03c79d47c59831c516c012168c02e50b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/youless-api/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/youless-api/default.nix b/pkgs/development/python-modules/youless-api/default.nix
index e64c3be228c2..683d6a5415a2 100644
--- a/pkgs/development/python-modules/youless-api/default.nix
+++ b/pkgs/development/python-modules/youless-api/default.nix
@@ -7,7 +7,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "youless-api";
   version = "2.2.1";
   pyproject = true;
@@ -15,11 +15,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "gjong";
     repo = "youless-python-bridge";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-uYKPn8P8AUtnFdgYEbxrQEgbviNRD8+2PBrO6ehMM1g=";
   };
 
-  env.PUBLISH_VERSION = version;
+  env.PUBLISH_VERSION = finalAttrs.version;
 
   build-system = [ setuptools ];
 
@@ -32,8 +32,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for YouLess sensors";
     homepage = "https://github.com/gjong/youless-python-bridge";
-    changelog = "https://github.com/gjong/youless-python-bridge/releases/tag/${version}";
+    changelog = "https://github.com/gjong/youless-python-bridge/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
