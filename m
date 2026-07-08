From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hk: 1.48.0 -> 1.50.0
Date: Wed, 08 Jul 2026 15:03:24 +0000
Message-ID: <539640.patch.bac07bce8871@nixpkgs.nixlore.dev>
In-Reply-To: <539640@nixpkgs.nixlore.dev>
References: <539640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539640/commits/bac07bce8871a19d791fcf830f519789473cb1e8
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hk/hk/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hk/hk/package.nix b/pkgs/by-name/hk/hk/package.nix
index 6e2ebfa81cd8..b22ac9c9fa35 100644
--- a/pkgs/by-name/hk/hk/package.nix
+++ b/pkgs/by-name/hk/hk/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hk";
-  version = "1.48.0";
+  version = "1.50.0";
 
   __structuredAttrs = true;
 
@@ -22,14 +22,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jdx";
     repo = "hk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jQVEKyFdzeVLBKkX3/zjJBXawxR6ayuf+8wSingESZA=";
+    hash = "sha256-1sty3JUxiT4UDPmoqR6vql9bQcoSR+xfq3dQzT6u6rY=";
   };
 
-  cargoHash = "sha256-QzjoLnHlGTdnNfsfaRn7ZVeTwQZumN87IOhubLcEDLQ=";
+  cargoHash = "sha256-oUgAzO7kWVlbw1ZvcjqIdV78tvXQYlV5bwvOSucQvWE=";
 
   nativeBuildInputs = [
     installShellFiles
-    versionCheckHook
     pkg-config
     usage
   ];
@@ -58,6 +57,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoTestFlags = [ "--all-features" ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd hk \
       --bash <($out/bin/hk completion bash) \
