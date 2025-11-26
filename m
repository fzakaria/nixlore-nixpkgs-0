From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mistral-common: 1.8.4 -> 1.8.5
Date: Wed, 26 Nov 2025 10:35:53 +0000
Message-ID: <465215.patch.3950db773f80@nixpkgs.nixlore.dev>
In-Reply-To: <465215@nixpkgs.nixlore.dev>
References: <465215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465215/commits/3950db773f803e8a2351795d0987801636bb1ab3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-common/compare/v1.8.4...v1.8.5

Changelog: https://github.com/mistralai/mistral-common/releases/tag/v1.8.5
---
 .../python-modules/mistral-common/default.nix | 30 +++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mistral-common/default.nix b/pkgs/development/python-modules/mistral-common/default.nix
index 305581a4ef91..2daf4cf77c13 100644
--- a/pkgs/development/python-modules/mistral-common/default.nix
+++ b/pkgs/development/python-modules/mistral-common/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "mistral-common";
-  version = "1.8.4";
+  version = "1.8.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "mistral-common";
     tag = "v${version}";
-    hash = "sha256-HB6dsqiDSLhjyANk7ZT/cU98mjJamegAF0uKH8GfgM8=";
+    hash = "sha256-k0En4QHQGzuUm6kdAyPQhbCrmwX3ay/xJ/ktCxiZIBk=";
   };
 
   build-system = [ setuptools ];
@@ -58,6 +58,32 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  optional-dependencies = lib.fix (self: {
+    opencv = [
+      opencv-python-headless
+    ];
+    sentencepiece = [
+      sentencepiece
+    ];
+    soundfile = [
+      soundfile
+    ];
+    soxr = [
+      soxr
+    ];
+    audio = self.soundfile ++ self.soxr;
+    image = self.opencv;
+    hf-hub = [
+      huggingface-hub
+    ];
+    server = [
+      click
+      fastapi
+      pydantic-settings
+    ]
+    ++ fastapi.optional-dependencies.standard;
+  });
+
   pythonImportsCheck = [ "mistral_common" ];
 
   nativeCheckInputs = [
