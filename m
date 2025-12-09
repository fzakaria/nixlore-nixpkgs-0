From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] rust-script: refactor, update meta attributes
Date: Tue, 09 Dec 2025 23:23:34 +0000
Message-ID: <469442.patch.0b0a7f4b6bb9@nixpkgs.nixlore.dev>
In-Reply-To: <469442@nixpkgs.nixlore.dev>
References: <469442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469442/commits/0b0a7f4b6bb97788c8e4d8ec42973b5bd73d4afb
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-script/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rust-script/package.nix b/pkgs/by-name/ru/rust-script/package.nix
index 413747abd8ae..6e64481aeb9c 100644
--- a/pkgs/by-name/ru/rust-script/package.nix
+++ b/pkgs/by-name/ru/rust-script/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "fornwall";
     repo = "rust-script";
     rev = finalAttrs.version;
-    sha256 = "sha256-Bb8ULD2MmZiSW/Tx5vAAHv95OMJ0EdWgR+NFhBkTlDU=";
+    hash = "sha256-Bb8ULD2MmZiSW/Tx5vAAHv95OMJ0EdWgR+NFhBkTlDU=";
   };
 
   cargoHash = "sha256-kxnylNZ8FsaR2S1o/p7qtlaXsBLDNv2PsFye0rcf/+A=";
@@ -34,13 +34,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   # tests require network access
+  # Upstream issue: https://github.com/fornwall/rust-script/issues/38
   doCheck = false;
 
   meta = {
-    description = "Run Rust files and expressions as scripts without any setup or compilation step";
+    description = "Tool to run Rust files and expressions as scripts without any setup or compilation step";
     mainProgram = "rust-script";
     homepage = "https://rust-script.org";
-    changelog = "https://github.com/fornwall/rust-script/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/fornwall/rust-script/blob/${finalAttrs.version}/CHANGELOG.md";
+    downloadPage = "https://github.com/fornwall/rust-script/releases/tag/${finalAttrs.version}";
     license = with lib.licenses; [
       mit # or
       asl20
