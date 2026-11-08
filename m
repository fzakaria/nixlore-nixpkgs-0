From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] octorus: fix build with sys libs, modernize
Date: Sun, 08 Nov 2026 21:26:05 +0000
Message-ID: <585126.patch.6bc5a3f809f8@nixpkgs.nixlore.dev>
In-Reply-To: <585126@nixpkgs.nixlore.dev>
References: <585126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585126/commits/6bc5a3f809f8ce487c5c54469111d3e0dc9f6e82
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/oc/octorus/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/oc/octorus/package.nix b/pkgs/by-name/oc/octorus/package.nix
index 32c5a19608a3..65a35c0b3d80 100644
--- a/pkgs/by-name/oc/octorus/package.nix
+++ b/pkgs/by-name/oc/octorus/package.nix
@@ -2,6 +2,8 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  pkg-config,
+  oniguruma,
   writableTmpDirAsHomeHook,
   gitMinimal,
   gh,
@@ -13,6 +15,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "octorus";
   version = "0.7.3";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ushironoko";
     repo = "octorus";
@@ -22,7 +26,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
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
