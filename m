From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pijul: output manpages
Date: Sat, 28 Nov 2026 13:55:06 +0000
Message-ID: <594578.patch.3239386ba610@nixpkgs.nixlore.dev>
In-Reply-To: <594578@nixpkgs.nixlore.dev>
References: <594578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594578/commits/3239386ba610d80c4637e09f314a3be495fc6810
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pijul/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pijul/package.nix b/pkgs/by-name/pi/pijul/package.nix
index 03ad8b7d784d..e60127e7d9d0 100644
--- a/pkgs/by-name/pi/pijul/package.nix
+++ b/pkgs/by-name/pi/pijul/package.nix
@@ -28,6 +28,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-LIvFveN3NhQUXWu809S7GviLKwcsS2E6Wt/vFku4fVE=";
 
+  outputs = [
+    "out"
+  ]
+  ++ lib.optional (stdenv.buildPlatform.canExecute stdenv.hostPlatform) "man";
+
   # Tests require a TTY, which the Nix sandbox does not provide.
   doCheck = false;
   nativeBuildInputs = [
@@ -45,7 +50,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildFeatures = lib.optional gitImportSupport "git";
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) /* bash */ ''
+    manpages=$(mktemp -d)
+    $out/bin/pijul docgen man "$manpages"
+    installManPage "$manpages"/*.1
+
     installShellCompletion --cmd pijul \
       --bash <($out/bin/pijul completion bash) \
       --fish <($out/bin/pijul completion fish) \
