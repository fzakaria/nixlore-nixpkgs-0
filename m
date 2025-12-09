From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] rust-script: use `finalAttrs` pattern
Date: Tue, 09 Dec 2025 23:23:33 +0000
Message-ID: <469442.patch.2f4c4532370f@nixpkgs.nixlore.dev>
In-Reply-To: <469442@nixpkgs.nixlore.dev>
References: <469442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469442/commits/2f4c4532370fb7c54cf24ead5651ed92d4a7cc49
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-script/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ru/rust-script/package.nix b/pkgs/by-name/ru/rust-script/package.nix
index 3e4840439fae..413747abd8ae 100644
--- a/pkgs/by-name/ru/rust-script/package.nix
+++ b/pkgs/by-name/ru/rust-script/package.nix
@@ -7,14 +7,14 @@
   versionCheckHook,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rust-script";
   version = "0.36.0";
 
   src = fetchFromGitHub {
     owner = "fornwall";
     repo = "rust-script";
-    rev = version;
+    rev = finalAttrs.version;
     sha256 = "sha256-Bb8ULD2MmZiSW/Tx5vAAHv95OMJ0EdWgR+NFhBkTlDU=";
   };
 
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage rec {
     description = "Run Rust files and expressions as scripts without any setup or compilation step";
     mainProgram = "rust-script";
     homepage = "https://rust-script.org";
-    changelog = "https://github.com/fornwall/rust-script/releases/tag/${version}";
+    changelog = "https://github.com/fornwall/rust-script/releases/tag/${finalAttrs.version}";
     license = with lib.licenses; [
       mit # or
       asl20
@@ -49,4 +49,4 @@ rustPlatform.buildRustPackage rec {
       acuteaangle
     ];
   };
-}
+})
