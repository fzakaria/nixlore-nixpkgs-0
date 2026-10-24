From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.http-message-signatures: 2.0.1 -> 2.2.0
Date: Sat, 24 Oct 2026 19:12:36 +0000
Message-ID: <578443.patch.e1ca4a14d36a@nixpkgs.nixlore.dev>
In-Reply-To: <578443@nixpkgs.nixlore.dev>
References: <578443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578443/commits/e1ca4a14d36aeb85c4794a1dcc8e45d71941c683
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pyauth/http-message-signatures/releases/tag/v2.2.0
---
 .../http-message-signatures/default.nix              | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/http-message-signatures/default.nix b/pkgs/development/python-modules/http-message-signatures/default.nix
index 679459c3a55b..9de98dfc354b 100644
--- a/pkgs/development/python-modules/http-message-signatures/default.nix
+++ b/pkgs/development/python-modules/http-message-signatures/default.nix
@@ -5,6 +5,8 @@
   fetchFromGitHub,
   hatch-vcs,
   hatchling,
+  http-sf,
+  pytest-mypy,
   pytestCheckHook,
   requests,
   typing-extensions,
@@ -12,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "http-message-signatures";
-  version = "2.0.1";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyauth";
     repo = "http-message-signatures";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GFOdefqcAia4ZHqt1XMS2dw2bQ3AzbY0AQm7b8niYRI=";
+    hash = "sha256-oGUVWI/mk8NM56GyedF04Ifz3x3XeOjO9AZr9oUjqZs=";
   };
 
   build-system = [
@@ -27,9 +29,13 @@ buildPythonPackage (finalAttrs: {
     hatch-vcs
   ];
 
-  dependencies = [ cryptography ];
+  dependencies = [
+    cryptography
+    http-sf
+  ];
 
   nativeCheckInputs = [
+    pytest-mypy
     pytestCheckHook
     requests
     typing-extensions
