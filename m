From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mistral-common: 1.12.0 -> 1.13.1
Date: Sat, 07 Nov 2026 04:10:30 +0000
Message-ID: <584265.patch.7545ba80952c@nixpkgs.nixlore.dev>
In-Reply-To: <584265@nixpkgs.nixlore.dev>
References: <584265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584265/commits/7545ba80952ca2d745f7a0a04ebb50c3e7bd0be1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mistral-common/default.nix | 82 ++++++++-----------
 1 file changed, 34 insertions(+), 48 deletions(-)

diff --git a/pkgs/development/python-modules/mistral-common/default.nix b/pkgs/development/python-modules/mistral-common/default.nix
index 4bb9c8296907..d25cdb6e6755 100644
--- a/pkgs/development/python-modules/mistral-common/default.nix
+++ b/pkgs/development/python-modules/mistral-common/default.nix
@@ -39,14 +39,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mistral-common";
-  version = "1.12.0";
+  version = "1.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "mistral-common";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XrSlPG7t1BJ+kcoMlZMwVRnKfNS656GlnatebgapRMY=";
+    hash = "sha256-BUX9ZkitJnqaFipMozFPOYvxhuxj9eOmemYyrYUD+Hg=";
   };
 
   build-system = [
@@ -61,51 +61,40 @@ buildPythonPackage (finalAttrs: {
     pydantic-extra-types
     requests
     tiktoken
+    # Dropped from pyproject.toml but still imported by mistral_common.guidance
     typing-extensions
   ];
 
-  optional-dependencies =
-    let
-      self = finalAttrs.finalPackage.optional-dependencies;
-    in
-    {
-      opencv = [
-        opencv-python-headless
-      ];
-      sentencepiece = [
-        sentencepiece
-      ];
-      soundfile = [
-        soundfile
-      ];
-      soxr = [
-        soxr
-      ];
-      audio = self.soundfile ++ self.soxr;
-      image = self.opencv;
-      guidance = [
-        jinja2
-        llguidance
-      ];
-      hf-hub = [
-        huggingface-hub
-      ];
-      server = [
-        click
-        fastapi
-        pydantic-settings
-        uvloop
-      ]
-      ++ fastapi.optional-dependencies.standard;
-      all =
-        self.opencv
-        ++ self.sentencepiece
-        ++ self.audio
-        ++ self.image
-        ++ self.guidance
-        ++ self.hf-hub
-        ++ self.server;
-    };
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
+    guidance = [
+      jinja2
+      llguidance
+    ];
+    hf-hub = [
+      huggingface-hub
+    ];
+    server = [
+      click
+      fastapi
+      pydantic-settings
+      uvloop
+    ]
+    ++ fastapi.optional-dependencies.standard;
+  });
 
   pythonImportsCheck = [ "mistral_common" ];
 
@@ -116,12 +105,9 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     uvicorn
   ]
-  ++ finalAttrs.finalPackage.optional-dependencies.all;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTests = [
-    # AssertionError, Extra items in the right set
-    "test_openai_chat_fields"
-
     # AssertionError: assert 0.028677442591911916 < 0.005
     "test_audio_base64"
   ];
