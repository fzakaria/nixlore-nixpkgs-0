From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.http-message-signatures: 2.2.0 -> 3.0.0
Date: Sat, 24 Oct 2026 19:12:37 +0000
Message-ID: <578443.patch.c5b179385b84@nixpkgs.nixlore.dev>
In-Reply-To: <578443@nixpkgs.nixlore.dev>
References: <578443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578443/commits/c5b179385b84693a5143dc92f304f4118b7a1c53
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pyauth/http-message-signatures/releases/tag/v3.0.0
---
 .../http-message-signatures/default.nix            | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/http-message-signatures/default.nix b/pkgs/development/python-modules/http-message-signatures/default.nix
index 9de98dfc354b..dc21b6997ebb 100644
--- a/pkgs/development/python-modules/http-message-signatures/default.nix
+++ b/pkgs/development/python-modules/http-message-signatures/default.nix
@@ -1,11 +1,13 @@
 {
   lib,
+  aiohttp,
   buildPythonPackage,
   cryptography,
   fetchFromGitHub,
   hatch-vcs,
   hatchling,
   http-sf,
+  httpx2,
   pytest-mypy,
   pytestCheckHook,
   requests,
@@ -14,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "http-message-signatures";
-  version = "2.2.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyauth";
     repo = "http-message-signatures";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oGUVWI/mk8NM56GyedF04Ifz3x3XeOjO9AZr9oUjqZs=";
+    hash = "sha256-3ADx7xaAVBStvFHFqffrIKO5SrgIROMs+yFt03IcP+A=";
   };
 
   build-system = [
@@ -34,12 +36,18 @@ buildPythonPackage (finalAttrs: {
     http-sf
   ];
 
+  optional-dependencies = {
+    aiohttp = [ aiohttp ];
+    httpx2 = [ httpx2 ];
+  };
+
   nativeCheckInputs = [
     pytest-mypy
     pytestCheckHook
     requests
     typing-extensions
-  ];
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   enabledTestPaths = [ "test/test.py" ];
 
