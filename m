From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.pyporscheconnectapi: migrate to finalAttrs
Date: Wed, 18 Feb 2026 09:46:12 +0000
Message-ID: <491706.patch.cb74adafdb39@nixpkgs.nixlore.dev>
In-Reply-To: <491706@nixpkgs.nixlore.dev>
References: <491706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491706/commits/cb74adafdb39be27a9f06b389218fe17317b3faa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyporscheconnectapi/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyporscheconnectapi/default.nix b/pkgs/development/python-modules/pyporscheconnectapi/default.nix
index 2e6f7f233b64..95bb88bb0ba0 100644
--- a/pkgs/development/python-modules/pyporscheconnectapi/default.nix
+++ b/pkgs/development/python-modules/pyporscheconnectapi/default.nix
@@ -8,7 +8,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyporscheconnectapi";
   version = "0.2.6";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "CJNE";
     repo = "pyporscheconnectapi";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-aiNCT1IYSXdlJfIoQsBnVn9FGHifkI8e35VCQGGAAZ0=";
   };
 
@@ -41,8 +41,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python client library for Porsche Connect API";
     homepage = "https://github.com/CJNE/pyporscheconnectapi";
-    changelog = "https://github.com/CJNE/pyporscheconnectapi/releases/tag/${src.tag}";
+    changelog = "https://github.com/CJNE/pyporscheconnectapi/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
