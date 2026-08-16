From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wyoming-faster-whisper: 3.5.0 -> 3.6.0
Date: Sun, 16 Aug 2026 11:39:10 +0000
Message-ID: <553295.patch.d67eee933524@nixpkgs.nixlore.dev>
In-Reply-To: <553295@nixpkgs.nixlore.dev>
References: <553295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553295/commits/d67eee9335249ef5c77f7a70bf67eff7ffac450d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OHF-Voice/wyoming-faster-whisper/releases/tag/v3.6.0
---
 .../home-automation/wyoming/faster-whisper.nix      | 13 +++++++++++--
 pkgs/by-name/wy/wyoming-faster-whisper/package.nix  |  9 +++++++--
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
index c0851d190ec8..65163d32b7d2 100644
--- a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
+++ b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
@@ -10,6 +10,8 @@ let
   cfg = config.services.wyoming.faster-whisper;
 
   inherit (lib)
+    any
+    hasInfix
     mapAttrsToList
     mkOption
     mkEnableOption
@@ -69,6 +71,7 @@ in
                   "auto"
                   "faster-whisper"
                   "onnx-asr"
+                  "qwen3-asr"
                   "sherpa"
                   "transformers"
                 ];
@@ -311,8 +314,13 @@ in
     in
     mkIf (cfg.servers != { }) {
       assertions = mapAttrsToList (server: options: {
-        assertion = options.sttLibrary != "faster-whisper" -> options.initialPrompt == null;
-        message = "wyoming-faster-whisper/${server}: Initial prompt is only supported when using `faster-whisper` as `sttLibrary`.";
+        assertion =
+          !lib.elem options.sttLibrary [
+            "faster-whisper"
+            "qwen3-asr"
+          ]
+          -> options.initialPrompt == null;
+        message = "wyoming-faster-whisper/${server}: Initial prompt is only supported when `sttLibrary` is `faster-whisper` or `qwen3-asr`.";
       }) cfg.servers;
 
       systemd.services = mapAttrs' (
@@ -321,6 +329,7 @@ in
           finalPackage = cfg.package.overridePythonAttrs (oldAttrs: {
             dependencies =
               oldAttrs.dependencies
+              ++ optionals (any (arg: hasInfix "--hass" arg) cfg.extraArgs) oldAttrs.optional-dependencies.hass
               ++ optionals options.zeroconf.enable oldAttrs.optional-dependencies.zeroconf
               ++ optionals (
                 options.sttLibrary == "onnx-asr" || options.sttLibrary == "auto" && options.language == "ru"
diff --git a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
index 1a3fac7572b7..4522e9992f37 100644
--- a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
+++ b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "wyoming-faster-whisper";
-  version = "3.5.0";
+  version = "3.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OHF-Voice";
     repo = "wyoming-faster-whisper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+RmP552zsvWbxIpfhmKNdU4EZSeEImUdaF827g6Tuco=";
+    hash = "sha256-E1B9Z0gcT5EnRFpfkPGV+c8uHwrpFYf9YqdZjgsnjNE=";
   };
 
   build-system = with python3Packages; [
@@ -44,6 +44,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ]
     ++ onnx-asr.optional-dependencies.cpu
     ++ onnx-asr.optional-dependencies.hub;
+    qwen3_asr = [
+      onnxruntime
+      tokenizers
+    ];
+    hass = [ aiohttp ];
     zeroconf = [
       wyoming
     ]
