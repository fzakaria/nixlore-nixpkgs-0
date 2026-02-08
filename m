From: "Diego" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb3: 3.0.1 -> 3.8.3
Date: Sun, 08 Feb 2026 19:53:47 +0000
Message-ID: <488435.patch.00929285f039@nixpkgs.nixlore.dev>
In-Reply-To: <488435@nixpkgs.nixlore.dev>
References: <488435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488435/commits/00929285f039d51f3bbdff3aac7660100b090323
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/influxdb3/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/in/influxdb3/package.nix b/pkgs/by-name/in/influxdb3/package.nix
index 454c968c49d8..ffa6d4a932cf 100644
--- a/pkgs/by-name/in/influxdb3/package.nix
+++ b/pkgs/by-name/in/influxdb3/package.nix
@@ -9,17 +9,17 @@
   makeWrapper,
   nix-update-script,
 }:
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "influxdb3";
-  version = "3.0.1";
+  version = "3.8.3";
   src = fetchFromGitHub {
     owner = "influxdata";
     repo = "influxdb";
-    rev = "8daccb7ee8f82ffae99b25236af9645fd60e448b";
-    hash = "sha256-tHnLD5W3KQ1cILRHNmXAi4lvQQSBVUPxYCXmXLMLwIs=";
+    rev = "73f689bb31d5ca13c4f950fefb40d5f6e6163019";
+    hash = "sha256-+eNv+/LJUBTJEL+jhkAq9sMSzFBAnuNdEaUwdWFtEMA=";
   };
 
-  cargoHash = "sha256-KnmaIbK/2tRXjCpOLHcadIX8Od7lVDOwZ+FgE+yFE+Q=";
+  cargoHash = "sha256-gICiNHbN85gKWY635zonJg6Fed5NeqDuzdQLBGkbm6g=";
 
   nativeBuildInputs = [
     makeWrapper
@@ -43,13 +43,14 @@ rustPlatform.buildRustPackage {
     rm influxdb3_process/build.rs
   '';
 
+  env.INFLUXDB3_BUILD_VERSION = finalAttrs.version;
+
   buildNoDefaultFeatures = true;
   buildFeatures = [
     "aws"
     "gcp"
     "azure"
     "jemalloc_replacing_malloc"
-    "system-py"
   ];
 
   postInstall = ''
@@ -83,4 +84,4 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [ oddlama ];
     mainProgram = "influxdb3";
   };
-}
+})
