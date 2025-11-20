From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] sentry-cli: reorder attributes
Date: Thu, 20 Nov 2025 17:06:10 +0000
Message-ID: <463522.patch.abebc574a532@nixpkgs.nixlore.dev>
In-Reply-To: <463522@nixpkgs.nixlore.dev>
References: <463522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463522/commits/abebc574a532c61f31b5e065fa3c432f3db94938
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sentry-cli/package.nix | 28 +++++++++++++-------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/se/sentry-cli/package.nix b/pkgs/by-name/se/sentry-cli/package.nix
index 5c2583140d5e..ac2ce6ec1b52 100644
--- a/pkgs/by-name/se/sentry-cli/package.nix
+++ b/pkgs/by-name/se/sentry-cli/package.nix
@@ -25,23 +25,31 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-8fz8bSQxqylTQ7mD/QbQ6gc8qlEdx/SDCjaB3uqFnGA=";
   };
 
-  # Needed to get openssl-sys to use pkgconfig.
-  OPENSSL_NO_VENDOR = 1;
-
   patches = lib.optionals stdenv.hostPlatform.isDarwin [
     (replaceVars ./fix-swift-lib-path.patch { swiftLib = lib.getLib swift; })
   ];
 
-  buildInputs = [ openssl ];
+  cargoHash = "sha256-3I0uKHpD4SpSeLSIAEjBxxAFfyS4WIvb76x7QAy53HM=";
+
+  # Needed to get openssl-sys to use pkgconfig.
+  env.OPENSSL_NO_VENDOR = 1;
+
+  # By default including `swiftpm` in `nativeBuildInputs` will take over `buildPhase`
+  dontUseSwiftpmBuild = true;
+  dontUseSwiftpmCheck = true;
+
+  __darwinAllowLocalNetworking = true;
 
   nativeBuildInputs = [
     installShellFiles
     pkg-config
   ]
-  ++ (lib.optionals stdenv.hostPlatform.isDarwin [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     swift
     swiftpm
-  ]);
+  ];
+
+  buildInputs = [ openssl ];
 
   nativeCheckInputs = [ gitMinimal ];
 
@@ -50,14 +58,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=integration::update::command_update"
   ];
 
-  # By default including `swiftpm` in `nativeBuildInputs` will take over `buildPhase`
-  dontUseSwiftpmBuild = true;
-  dontUseSwiftpmCheck = true;
-
-  __darwinAllowLocalNetworking = true;
-
-  cargoHash = "sha256-3I0uKHpD4SpSeLSIAEjBxxAFfyS4WIvb76x7QAy53HM=";
-
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd sentry-cli \
         --bash <($out/bin/sentry-cli completions bash) \
