From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wyoming-piper: 1.6.3 -> 2.0.0
Date: Mon, 22 Sep 2025 21:44:09 +0000
Message-ID: <445344.patch.3ceacb3a643f@nixpkgs.nixlore.dev>
In-Reply-To: <445344@nixpkgs.nixlore.dev>
References: <445344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445344/commits/3ceacb3a643fe9e88b31896db064659a7610d5fe
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rhasspy/wyoming-piper/blob/a9bedf7947b6813807caa9eba22c745cad68e5c1/CHANGELOG.md
---
 .../services/home-automation/wyoming/piper.nix     |  2 +-
 pkgs/by-name/wy/wyoming-piper/package.nix          | 14 ++++++++++----
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/home-automation/wyoming/piper.nix b/nixos/modules/services/home-automation/wyoming/piper.nix
index c43f7ab1e00f..22f50f784f1b 100644
--- a/nixos/modules/services/home-automation/wyoming/piper.nix
+++ b/nixos/modules/services/home-automation/wyoming/piper.nix
@@ -169,7 +169,7 @@ in
                 options.lengthScale
                 "--noise-scale"
                 options.noiseScale
-                "--noise-w"
+                "--noise-w-scale"
                 options.noiseWidth
               ]
               ++ lib.optionals options.streaming [
diff --git a/pkgs/by-name/wy/wyoming-piper/package.nix b/pkgs/by-name/wy/wyoming-piper/package.nix
index e32c5689a98c..0bad3b4ec635 100644
--- a/pkgs/by-name/wy/wyoming-piper/package.nix
+++ b/pkgs/by-name/wy/wyoming-piper/package.nix
@@ -1,19 +1,20 @@
 {
   lib,
   python3Packages,
+  piper-tts,
   fetchFromGitHub,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "wyoming-piper";
-  version = "1.6.3";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "wyoming-piper";
-    tag = "v${version}";
-    hash = "sha256-Opnv4PtLZpG2kBAuJ8xWsQpJ2y9G9zYFsHQm7nwjUKk=";
+    rev = "a9bedf7947b6813807caa9eba22c745cad68e5c1";
+    hash = "sha256-Ld+UZguvtVig+g4hepLnC0PEYU/yST4cpI5bLfeTVkw=";
   };
 
   build-system = with python3Packages; [
@@ -22,11 +23,14 @@ python3Packages.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "regex"
+    "sentence-stream"
     "wyoming"
   ];
 
   dependencies = with python3Packages; [
     regex
+    piper-tts
+    sentence-stream
     wyoming
   ];
 
@@ -34,6 +38,8 @@ python3Packages.buildPythonApplication rec {
     "wyoming_piper"
   ];
 
+  doCheck = false; # only test requires network
+
   nativeCheckInputs = with python3Packages; [
     numpy
     pytest-asyncio
@@ -47,7 +53,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   meta = with lib; {
-    changelog = "https://github.com/rhasspy/wyoming-piper/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/rhasspy/wyoming-piper/blob/${src.rev}/CHANGELOG.md";
     description = "Wyoming Server for Piper";
     mainProgram = "wyoming-piper";
     homepage = "https://github.com/rhasspy/wyoming-piper";
