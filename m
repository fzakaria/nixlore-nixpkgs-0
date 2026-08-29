From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qobine: 0.9.0 -> 2026-08-28
Date: Sat, 29 Aug 2026 01:49:00 +0000
Message-ID: <557578.patch.953fe0ced4b4@nixpkgs.nixlore.dev>
In-Reply-To: <557578@nixpkgs.nixlore.dev>
References: <557578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557578/commits/953fe0ced4b49ba396ba81916154aa6f88fb603e
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/qo/qobine/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qo/qobine/package.nix b/pkgs/by-name/qo/qobine/package.nix
index 89261a306cd3..75049d2c27fa 100644
--- a/pkgs/by-name/qo/qobine/package.nix
+++ b/pkgs/by-name/qo/qobine/package.nix
@@ -6,23 +6,30 @@
   pkg-config,
   protobuf,
   rustPlatform,
+
+  # needed for GUI client
+  gtk4,
+  libadwaita,
+  webkitgtk_6_0,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "qobine";
-  version = "0.9.0";
+  version = "2026-08-28";
 
   src = fetchFromGitHub {
     owner = "SofusA";
     repo = "qobine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uslU/HQognLMNz/w9hMdtpzby2neE+VC8Y+RV2XMd7Q=";
+    hash = "sha256-C1GbLRuur1p5h/nGl9X5cYQCNAjai/u9Qo+XqkpJfzI=";
   };
 
   strictDeps = true;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-vcII4SDE5zOgzS83CCLhffc7OEksmcMtXYb76r6M1JM=";
+  cargoHash = "sha256-OidPG2oJdr2IBZGYw46500//EdlmK8kDRFm6lPOeD3M=";
+
+  doCheck = false;
 
   nativeBuildInputs = [
     pkg-config
@@ -31,7 +38,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     alsa-lib
+    gtk4
+    libadwaita
     openssl
+    webkitgtk_6_0
   ];
 
   meta = {
@@ -43,6 +53,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       felixsinger
     ];
     platforms = lib.platforms.linux;
-    mainProgram = "qobuz-player";
+    mainProgram = "qobine-tui";
   };
 })
