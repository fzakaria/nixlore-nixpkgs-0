From: "jagadam97" <dineshjagadam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solana-cli: fix build failing due to unused_imports warning
Date: Fri, 20 Feb 2026 22:44:04 +0000
Message-ID: <492606.patch.3cc5dae74c33@nixpkgs.nixlore.dev>
In-Reply-To: <492606@nixpkgs.nixlore.dev>
References: <492606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492606/commits/3cc5dae74c3359e3ab95b856673a0d8fd383ff72
X-GitHub-Login: jagadam97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solana-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/solana-cli/package.nix b/pkgs/by-name/so/solana-cli/package.nix
index 654a6c95b2e5..b8ee40307883 100644
--- a/pkgs/by-name/so/solana-cli/package.nix
+++ b/pkgs/by-name/so/solana-cli/package.nix
@@ -57,7 +57,7 @@ rustPlatform.buildRustPackage rec {
   cargoBuildFlags = map (n: "--bin=${n}") solanaPkgs;
 
   env = {
-    RUSTFLAGS = "-Amismatched_lifetime_syntaxes -Adead_code -Aunused_parens";
+    RUSTFLAGS = "-Amismatched_lifetime_syntaxes -Adead_code -Aunused_parens -Aunused_imports";
     LIBCLANG_PATH = "${libclang.lib}/lib";
 
     # Used by build.rs in the rocksdb-sys crate. If we don't set these, it would
