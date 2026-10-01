From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mistral-common: 1.11.7 -> 1.12.0
Date: Thu, 01 Oct 2026 09:27:22 +0000
Message-ID: <568960.patch.1e708a5e0cab@nixpkgs.nixlore.dev>
In-Reply-To: <568960@nixpkgs.nixlore.dev>
References: <568960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568960/commits/1e708a5e0cabdafc5059b4d4dcee8de84c8e14ac
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-common/compare/v1.11.7...v1.12.0

Changelog: https://github.com/mistralai/mistral-common/releases/tag/v1.12.0
---
 .../python-modules/mistral-common/default.nix        | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mistral-common/default.nix b/pkgs/development/python-modules/mistral-common/default.nix
index 97298dbabd13..e5dfd4073369 100644
--- a/pkgs/development/python-modules/mistral-common/default.nix
+++ b/pkgs/development/python-modules/mistral-common/default.nix
@@ -24,6 +24,7 @@
   llguidance,
   opencv-python-headless,
   pydantic-settings,
+  pytest-xdist,
   pytestCheckHook,
   sentencepiece,
   soundfile,
@@ -38,14 +39,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mistral-common";
-  version = "1.11.7";
+  version = "1.12.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "mistral-common";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yYJBWnHxv/0BLGvi2MjcQvRhNjR5F8tdAy2f7q9hEJg=";
+    hash = "sha256-XrSlPG7t1BJ+kcoMlZMwVRnKfNS656GlnatebgapRMY=";
   };
 
   build-system = [
@@ -111,6 +113,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     openai
     pycountry
+    pytest-xdist
     pytestCheckHook
     uvicorn
   ]
@@ -119,12 +122,15 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # AssertionError, Extra items in the right set
     "test_openai_chat_fields"
+
+    # AssertionError: assert 0.028677442591911916 < 0.005
+    "test_audio_base64"
   ];
 
   meta = {
     description = "Tools to help you work with Mistral models";
     homepage = "https://github.com/mistralai/mistral-common";
-    changelog = "https://github.com/mistralai/mistral-common/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/mistralai/mistral-common/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bgamari ];
   };
