From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.fastmcp: 2.14.2 -> 2.14.3
Date: Tue, 13 Jan 2026 13:01:31 +0000
Message-ID: <479675.patch.fcad375828a5@nixpkgs.nixlore.dev>
In-Reply-To: <479675@nixpkgs.nixlore.dev>
References: <479675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479675/commits/fcad375828a5b0cc5d1af2eae1c1269033793e87
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jlowin/fastmcp/compare/v2.14.2...v2.14.3

Changelog: https://github.com/jlowin/fastmcp/releases/tag/v2.14.3
---
 pkgs/development/python-modules/fastmcp/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 150744345889..088cee19b054 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -10,6 +10,7 @@
   uv-dynamic-versioning,
 
   # dependencies
+  anthropic,
   authlib,
   cyclopts,
   exceptiongroup,
@@ -29,7 +30,6 @@
   websockets,
 
   # tests
-  anthropic,
   dirty-equals,
   email-validator,
   fastapi,
@@ -45,14 +45,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastmcp";
-  version = "2.14.2";
+  version = "2.14.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jlowin";
     repo = "fastmcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JqDsHmhuRom4CPmQd0sMaBtgypHDtwVJ4I3fnOLjnd8=";
+    hash = "sha256-vlwS4gpKMkmHh5Yr09ZMNFzpiEKjzJoJJNN3KxSBn3g=";
   };
 
   build-system = [
@@ -84,6 +84,7 @@ buildPythonPackage (finalAttrs: {
   ++ pydantic.optional-dependencies.email;
 
   optional-dependencies = {
+    anthropic = [ anthropic ];
     openai = [ openai ];
   };
 
@@ -94,7 +95,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    anthropic
     dirty-equals
     email-validator
     fastapi
