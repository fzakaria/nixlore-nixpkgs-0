From: "jagadam97" <dineshjagadam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solana-cli: fix build failing due to unused_parens warning
Date: Sat, 21 Feb 2026 13:18:31 +0000
Message-ID: <492768.patch.961efef2aafe@nixpkgs.nixlore.dev>
In-Reply-To: <492768@nixpkgs.nixlore.dev>
References: <492768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492768/commits/961efef2aafe123b4250c0ac99f6809f3150a011
X-GitHub-Login: jagadam97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Unstable has already moved to v3.0.
---
 pkgs/by-name/so/solana-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/solana-cli/package.nix b/pkgs/by-name/so/solana-cli/package.nix
index 283024e6a55b..f7e132c6ae77 100644
--- a/pkgs/by-name/so/solana-cli/package.nix
+++ b/pkgs/by-name/so/solana-cli/package.nix
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage rec {
 
   strictDeps = true;
   cargoBuildFlags = map (n: "--bin=${n}") solanaPkgs;
-  RUSTFLAGS = "-Amismatched_lifetime_syntaxes -Adead_code";
+  RUSTFLAGS = "-Amismatched_lifetime_syntaxes -Adead_code -Aunused_parens";
   LIBCLANG_PATH = "${libclang.lib}/lib";
 
   # Even tho the tests work, a shit ton of them try to connect to a local RPC
