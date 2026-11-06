From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python3Packages.aio-ownet: 0.0.5 -> 0.1.0
Date: Fri, 06 Nov 2026 01:24:05 +0000
Message-ID: <583840.patch.d07b99b133de@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/d07b99b133dea80bdd8baf5b6e64c87fccb0da48
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hacf-fr/aio-ownet/compare/v0.0.5...v0.1.0

Changelog: https://github.com/hacf-fr/aio-ownet/releases/tag/v0.1.0
---
 .../python-modules/aio-ownet/default.nix      | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/aio-ownet/default.nix b/pkgs/development/python-modules/aio-ownet/default.nix
index 71a3e1b8e207..ba0fea440391 100644
--- a/pkgs/development/python-modules/aio-ownet/default.nix
+++ b/pkgs/development/python-modules/aio-ownet/default.nix
@@ -1,33 +1,40 @@
 {
+  lib,
   buildPythonPackage,
-  click,
   fetchFromGitHub,
-  lib,
-  poetry-core,
+  pyprojectVersionPatchHook,
+  pytest-asyncio,
   pytestCheckHook,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "aio-ownet";
-  version = "0.0.5";
+  version = "0.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hacf-fr";
     repo = "aio-ownet";
     tag = "v${version}";
-    hash = "sha256-KgQasltfoffVjCDX9s98qnZrv+VLiEffLi9FnUD5vXc=";
+    hash = "sha256-+RIfCtLQu2OBBlj5Lcd7/iiXMuSlvJq3EcXBaXw4T1I=";
   };
 
-  build-system = [ poetry-core ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.12.21,<0.13" "uv_build"
+  '';
 
-  optional-dependencies = {
-    cli = [ click ];
-  };
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
+  build-system = [ uv-build ];
 
   pythonImportsCheck = [ "aio_ownet" ];
 
   nativeCheckInputs = [
+    pytest-asyncio
     pytestCheckHook
   ];
 
