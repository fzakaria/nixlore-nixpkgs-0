From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] sentry-cli: enable tests
Date: Thu, 20 Nov 2025 17:06:07 +0000
Message-ID: <463522.patch.0073044d492b@nixpkgs.nixlore.dev>
In-Reply-To: <463522@nixpkgs.nixlore.dev>
References: <463522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463522/commits/0073044d492b5190725a303434def9de3a2f5903
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sentry-cli/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/sentry-cli/package.nix b/pkgs/by-name/se/sentry-cli/package.nix
index 9581aae333eb..95e3ffcc5e2b 100644
--- a/pkgs/by-name/se/sentry-cli/package.nix
+++ b/pkgs/by-name/se/sentry-cli/package.nix
@@ -9,6 +9,7 @@
   swift,
   swiftpm,
   replaceVars,
+  gitMinimal,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -21,7 +22,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     tag = finalAttrs.version;
     hash = "sha256-8fz8bSQxqylTQ7mD/QbQ6gc8qlEdx/SDCjaB3uqFnGA=";
   };
-  doCheck = false;
 
   # Needed to get openssl-sys to use pkgconfig.
   OPENSSL_NO_VENDOR = 1;
@@ -31,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [ openssl ];
+
   nativeBuildInputs = [
     installShellFiles
     pkg-config
@@ -40,8 +41,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     swiftpm
   ]);
 
+  nativeCheckInputs = [ gitMinimal ];
+
+  checkFlags = [
+    "--skip=integration::send_metric::command_send_metric"
+    "--skip=integration::update::command_update"
+  ];
+
   # By default including `swiftpm` in `nativeBuildInputs` will take over `buildPhase`
   dontUseSwiftpmBuild = true;
+  dontUseSwiftpmCheck = true;
+
+  __darwinAllowLocalNetworking = true;
 
   cargoHash = "sha256-3I0uKHpD4SpSeLSIAEjBxxAFfyS4WIvb76x7QAy53HM=";
 
