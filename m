From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octorus: fix build with system oniguruma
Date: Tue, 10 Nov 2026 16:12:25 +0000
Message-ID: <586216.patch.15347ad35c90@nixpkgs.nixlore.dev>
In-Reply-To: <586216@nixpkgs.nixlore.dev>
References: <586216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586216/commits/15347ad35c906532a1e6eb715eb4f1d9b3befc03
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octorus/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/oc/octorus/package.nix b/pkgs/by-name/oc/octorus/package.nix
index 32c5a19608a3..d260230d9cbf 100644
--- a/pkgs/by-name/oc/octorus/package.nix
+++ b/pkgs/by-name/oc/octorus/package.nix
@@ -6,6 +6,8 @@
   gitMinimal,
   gh,
   makeWrapper,
+  pkg-config,
+  oniguruma,
   versionCheckHook,
 }:
 
@@ -22,7 +24,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-epAMROmX0Kgp5SEDCTLy55bF7ArWzhgq8Phhk/2PINY=";
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [ oniguruma ];
 
   nativeCheckInputs = [
     gitMinimal
