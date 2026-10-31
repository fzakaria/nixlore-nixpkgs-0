From: "Markus Zoppelt" <markus@zoppelt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portfolio_rs: 0.7.0 -> 0.9.1
Date: Sat, 31 Oct 2026 09:43:19 +0000
Message-ID: <581320.patch.4658008b847f@nixpkgs.nixlore.dev>
In-Reply-To: <581320@nixpkgs.nixlore.dev>
References: <581320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581320/commits/4658008b847f23ae32e5adf4a86ba35b51ebd0ea
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/MarkusZoppelt/portfolio_rs/releases/tag/v0.9.1

Also add passthru.updateScript so r-ryantm picks up new releases
directly from GitHub instead of relying on Repology, and drop a skip
flag for a test that no longer exists.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/po/portfolio_rs/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/portfolio_rs/package.nix b/pkgs/by-name/po/portfolio_rs/package.nix
index 35dfe4e2d186..4d957b184296 100644
--- a/pkgs/by-name/po/portfolio_rs/package.nix
+++ b/pkgs/by-name/po/portfolio_rs/package.nix
@@ -4,20 +4,21 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "portfolio_rs";
-  version = "0.7.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "MarkusZoppelt";
     repo = "portfolio_rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SuukTNEfPOCCE5bg08/K7M68R2dAe75cch39whtcSWg=";
+    hash = "sha256-UKk74q24DrQpMJG49cmi8pR10h3a55K5qK4tmRcn4NM=";
   };
 
-  cargoHash = "sha256-L14Cu/Gex6FGeSEL7zcY+E6khtkH6fwzqkjHm67ALUw=";
+  cargoHash = "sha256-mXm6JXDri9zYdc8nkpuylewz095lcR5H02YhPLyA5wA=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
@@ -28,9 +29,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=test_get_quote_price"
     "--skip=test_get_historic_price"
     "--skip=test_handle_position"
-    "--skip=test_get_historic_total_value"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Command line tool for managing financial investment portfolios.";
     homepage = "https://github.com/MarkusZoppelt/portfolio_rs";
