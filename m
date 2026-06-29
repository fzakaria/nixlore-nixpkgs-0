From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] python314Packages.aiovban: 0.7.0 -> 1.1.0
Date: Mon, 29 Jun 2026 15:38:27 +0000
Message-ID: <536704.patch.4f1def1558f9@nixpkgs.nixlore.dev>
In-Reply-To: <536704@nixpkgs.nixlore.dev>
References: <536704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536704/commits/4f1def1558f94029e0723c7539451a1a0dfa0036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wmbest2/aiovban/compare/v0.7.0...v1.1.0

Changelog: https://github.com/wmbest2/aiovban/releases/tag/v0.8.0
Changelog: https://github.com/wmbest2/aiovban/releases/tag/v1.0.2
Changelog: https://github.com/wmbest2/aiovban/releases/tag/v1.0.3
Changelog: https://github.com/wmbest2/aiovban/releases/tag/v1.0.4
Changelog: https://github.com/wmbest2/aiovban/releases/tag/v1.0.5
Changelog: https://github.com/wmbest2/aiovban/releases/tag/v1.0.6
Changelog: https://github.com/wmbest2/aiovban/releases/tag/v1.0.7
Changelog: https://github.com/wmbest2/aiovban/releases/tag/v1.1.0
---
 .../python-modules/aiovban/default.nix        | 30 +++++++++++++++----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiovban/default.nix b/pkgs/development/python-modules/aiovban/default.nix
index 67440599968d..5f56f697b3e9 100644
--- a/pkgs/development/python-modules/aiovban/default.nix
+++ b/pkgs/development/python-modules/aiovban/default.nix
@@ -1,32 +1,52 @@
 {
   lib,
+  aiovban-pyaudio,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
   pytestCheckHook,
+  textual,
+  uv-build,
   music-assistant,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aiovban";
-  version = "0.7.0";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wmbest2";
     repo = "aiovban";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0mhpmpsV0zSOWbhrPF9bfR9xAtJe6X57guWDZWMH6f0=";
+    hash = "sha256-yPp4+aQGJISTIFI/OoO7+mAR8daEytxrQn21SsFWEyc=";
   };
 
-  build-system = [ setuptools ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.10.0,<0.11.0" "uv_build"
+  '';
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  build-system = [ uv-build ];
+
+  dependencies = [ textual ];
+
+  # avoid infinite recursion with aiovban-pyaudio
+  doCheck = false;
+
+  nativeCheckInputs = [
+    aiovban-pyaudio
+    pytestCheckHook
+  ]
+  ++ aiovban-pyaudio.optional-dependencies.cli;
 
   pythonImportsCheck = [
     "aiovban"
   ];
 
+  passthru.tests = finalAttrs.finalPackage.overrideAttrs (_: {
+    doInstallCheck = true;
+  });
+
   meta = {
     changelog = "https://github.com/wmbest2/aiovban/releases/tag/${finalAttrs.src.tag}";
     description = "Asyncio VBAN Protocol Wrapper";
