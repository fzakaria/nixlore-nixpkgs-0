From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wyoming-faster-whisper: 3.8.1 -> 3.9.1
Date: Sat, 21 Nov 2026 00:03:30 +0000
Message-ID: <591083.patch.bf15da72c730@nixpkgs.nixlore.dev>
In-Reply-To: <591083@nixpkgs.nixlore.dev>
References: <591083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591083/commits/bf15da72c730c3d6699e0ab1734ea961c1bd9311
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OHF-Voice/wyoming-faster-whisper/releases/tag/v3.9.0
https://github.com/OHF-Voice/wyoming-faster-whisper/releases/tag/v3.9.1
---
 .../services/home-automation/wyoming/faster-whisper.nix     | 1 +
 pkgs/by-name/wy/wyoming-faster-whisper/package.nix          | 6 ++++--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
index f774500dffa6..f5bc5d2bf22f 100644
--- a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
+++ b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
@@ -70,6 +70,7 @@ in
                 type = enum [
                   "auto"
                   "faster-whisper"
+                  "funasr"
                   "onnx-asr"
                   "qwen3-asr"
                   "sherpa"
diff --git a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
index 41e394c44a41..ab715f6c1b90 100644
--- a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
+++ b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "wyoming-faster-whisper";
-  version = "3.8.1";
+  version = "3.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OHF-Voice";
     repo = "wyoming-faster-whisper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ciWOlcfYoA1/njH0k7oxgiJZYxRJpbAk6leWW9MFpg4=";
+    hash = "sha256-cNfMNyt+q9vBVuto+a/DCJwV+GH3QOLVEw2MUSRlNX4=";
   };
 
   build-system = with python3Packages; [
@@ -21,11 +21,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
+    "av"
     "faster-whisper"
     "wyoming"
   ];
 
   dependencies = with python3Packages; [
+    av
     faster-whisper
     pysilero-vad
     wyoming
