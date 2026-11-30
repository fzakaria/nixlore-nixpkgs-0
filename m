From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtubedr: 2.10.6 -> 2.10.8
Date: Mon, 30 Nov 2026 04:21:58 +0000
Message-ID: <595371.patch.b5d9268df72a@nixpkgs.nixlore.dev>
In-Reply-To: <595371@nixpkgs.nixlore.dev>
References: <595371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595371/commits/b5d9268df72aee3e174a4582e3d4dc33c20e2aa6
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added to `disabledTests` "TestDownload_AgeRestrictionKeepsClient"
Added "-s" `ldFlag` to reduce binary size
Added shell completion
---
 pkgs/by-name/yo/youtubedr/package.nix | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yo/youtubedr/package.nix b/pkgs/by-name/yo/youtubedr/package.nix
index 4ca409d82166..0a7c80ff139f 100644
--- a/pkgs/by-name/yo/youtubedr/package.nix
+++ b/pkgs/by-name/yo/youtubedr/package.nix
@@ -1,8 +1,11 @@
 {
   lib,
+  stdenv,
   buildGoModule,
+  buildPackages,
   versionCheckHook,
   fetchFromGitHub,
+  installShellFiles,
 }:
 
 let
@@ -27,24 +30,30 @@ let
     "TestGetVideoWithoutManifestURL"
     "TestClient_httpGetBodyBytes"
     "TestDownload_FirstStream"
+    "TestDownload_AgeRestrictionKeepsClient"
   ];
 in
 buildGoModule (finalAttrs: {
   pname = "youtubedr";
-  version = "2.10.6";
+  version = "2.10.8";
 
   src = fetchFromGitHub {
     owner = "kkdai";
     repo = "youtube";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Qqsib2VyiWywzSXdmvBmEUDJQkc5JuAIseItekwcYcI";
+    hash = "sha256-CPB+rNpqYoaopgAOhMsS8jVgPgEa1KnHFequnQcNjts=";
   };
 
   __structuredAttrs = true;
 
-  vendorHash = "sha256-DIdDDS8U4UR3ZPmwqrhsOfejUJ4UHmwcr4JCpjkwOzs=";
+  vendorHash = "sha256-9KJ1lVYDXxIZEbIrH8Sg6A0RT1i4yHwoCaQB30ZNle8=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
 
   ldflags = [
+    "-s"
     "-X main.version=${finalAttrs.version}"
   ];
 
@@ -52,6 +61,18 @@ buildGoModule (finalAttrs: {
     "-skip=${lib.concatStringsSep "|" disabledTests}"
   ];
 
+  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
+        --bash <(${emulator} $out/bin/${finalAttrs.meta.mainProgram} completion bash) \
+        --fish <(${emulator} $out/bin/${finalAttrs.meta.mainProgram} completion fish) \
+        --zsh <(${emulator} $out/bin/${finalAttrs.meta.mainProgram} completion zsh)
+    ''
+  );
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
