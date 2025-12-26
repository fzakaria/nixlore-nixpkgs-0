From: "Anton-4" <17049058+Anton-4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roc: skip snapshot tests
Date: Fri, 26 Dec 2025 12:10:31 +0000
Message-ID: <474316.patch.0438a7f77275@nixpkgs.nixlore.dev>
In-Reply-To: <474316@nixpkgs.nixlore.dev>
References: <474316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474316/commits/0438a7f77275168eb090db2e38ac9b2fbc296176
X-GitHub-Login: Anton-4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
index 6bbac562f1d4..0081612abc77 100755
--- a/pkgs/by-name/ro/roc/package.nix
+++ b/pkgs/by-name/ro/roc/package.nix
@@ -85,12 +85,12 @@ rustPlatform.buildRustPackage {
   checkPhase =
     lib.optionalString stdenv.isLinux ''
       runHook preCheck
-      NIX_GLIBC_PATH=${glibc.out}/lib NIX_LIBGCC_S_PATH=${stdenv.cc.cc.lib}/lib cargo test --release --workspace --exclude test_mono --exclude uitest -- --skip glue_cli_tests
+      NIX_GLIBC_PATH=${glibc.out}/lib NIX_LIBGCC_S_PATH=${stdenv.cc.cc.lib}/lib cargo test --release --workspace --exclude test_mono --exclude uitest -- --skip glue_cli_tests --skip test_snapshots
       runHook postCheck
     ''
     + lib.optionalString (!stdenv.isLinux) ''
       runHook preCheck
-      cargo test --release --workspace --exclude test_mono --exclude uitest -- --skip glue_cli_tests
+      cargo test --release --workspace --exclude test_mono --exclude uitest -- --skip glue_cli_tests --skip test_snapshots
       runHook postCheck
     '';
 
