From: "StabbarN" <921390+StabbarN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sentry-cli: 2.58.2 -> 3.4.1
Date: Wed, 06 May 2026 06:52:50 +0000
Message-ID: <517154.patch.b8e576d87d0a@nixpkgs.nixlore.dev>
In-Reply-To: <517154@nixpkgs.nixlore.dev>
References: <517154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517154/commits/b8e576d87d0a75dcc1364397de2c97385268d228
X-GitHub-Login: StabbarN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sentry-cli/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/se/sentry-cli/package.nix b/pkgs/by-name/se/sentry-cli/package.nix
index 52a9b1f73252..c87976b3b2ca 100644
--- a/pkgs/by-name/se/sentry-cli/package.nix
+++ b/pkgs/by-name/se/sentry-cli/package.nix
@@ -12,24 +12,25 @@
   gitMinimal,
   versionCheckHook,
   nix-update-script,
+  curl,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sentry-cli";
-  version = "2.58.2";
+  version = "3.4.1";
 
   src = fetchFromGitHub {
     owner = "getsentry";
     repo = "sentry-cli";
     tag = finalAttrs.version;
-    hash = "sha256-2dxnAwxIdmeA53PETUyDUgi1T4ZH9faBvPCMdRPUDxw=";
+    hash = "sha256-tL/FiEsNsymIb0H4Y0dIGqna5Lmh1ZxaScS0OIH1mSs=";
   };
 
   patches = lib.optionals stdenv.hostPlatform.isDarwin [
     (replaceVars ./fix-swift-lib-path.patch { swiftLib = lib.getLib swift; })
   ];
 
-  cargoHash = "sha256-CwULTOZN2TTpB8heLuegID38ub6J3XoiY7l7UW1VcGo=";
+  cargoHash = "sha256-CcWNQ8uvc9CrkirW0zaqmMRHCcoLr4ujmZxKNbO2etE=";
 
   # Needed to get openssl-sys to use pkgconfig.
   env.OPENSSL_NO_VENDOR = 1;
@@ -49,7 +50,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     swiftpm
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    curl
+  ];
 
   nativeCheckInputs = [ gitMinimal ];
 
@@ -73,7 +77,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     homepage = "https://docs.sentry.io/cli/";
-    license = lib.licenses.bsd3;
+    license = lib.licenses.fsl11Mit;
     description = "Command line utility to work with Sentry";
     mainProgram = "sentry-cli";
     changelog = "https://github.com/getsentry/sentry-cli/raw/${finalAttrs.version}/CHANGELOG.md";
