From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.fastapi-sso: 0.22.0 -> 0.23.0
Date: Fri, 30 Oct 2026 09:01:57 +0000
Message-ID: <580874.patch.a38b76b1cbc8@nixpkgs.nixlore.dev>
In-Reply-To: <580874@nixpkgs.nixlore.dev>
References: <580874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580874/commits/a38b76b1cbc8bc1a3f06bfc5b50eda3407930b20
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tomasvotava/fastapi-sso/releases/tag/0.23.0
---
 pkgs/development/python-modules/fastapi-sso/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi-sso/default.nix b/pkgs/development/python-modules/fastapi-sso/default.nix
index 8b8152a16576..6b5596e81bba 100644
--- a/pkgs/development/python-modules/fastapi-sso/default.nix
+++ b/pkgs/development/python-modules/fastapi-sso/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cryptography,
   email-validator,
   fastapi,
   fetchFromGitHub,
@@ -17,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastapi-sso";
-  version = "0.22.0";
+  version = "0.23.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tomasvotava";
     repo = "fastapi-sso";
     tag = finalAttrs.version;
-    hash = "sha256-dEyM/K0ljzFERMOth4Z9iQWnksbh98KybJ8kNJ5N7ic=";
+    hash = "sha256-9XAT9dL2zsnaB3QHORgcmxUSk3+QUbnu3I8z5Ry+X+g=";
   };
 
   build-system = [ poetry-core ];
@@ -39,6 +40,7 @@ buildPythonPackage (finalAttrs: {
   ++ pydantic.optional-dependencies.email;
 
   nativeCheckInputs = [
+    cryptography
     email-validator
     pytest-asyncio
     pytest-cov-stub
