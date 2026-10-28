From: "Jonas Gloning" <34194370+jonasgloning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "duckdb: prevent excessive log spam"
Date: Wed, 28 Oct 2026 09:50:54 +0000
Message-ID: <579992.patch.21deba1e09b3@nixpkgs.nixlore.dev>
In-Reply-To: <579992@nixpkgs.nixlore.dev>
References: <579992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579992/commits/21deba1e09b3294b5784bd7fde6292bae16bf24a
X-GitHub-Login: jonasgloning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 881112e13ed52bc288bcf5ef981a2e11d53ef701.
---
 pkgs/by-name/du/duckdb/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
index 69ad24df70a8..5985ccc6f280 100644
--- a/pkgs/by-name/du/duckdb/package.nix
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -82,10 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!canExecute) [
     (lib.cmakeFeature "DUCKDB_EXPLICIT_PLATFORM" duckdbPlatform)
-  ]
-  ++ lib.optionals stdenv.cc.isGNU [
-    # causes massive amounts of logs, exceeding hydra's limits on some platforms
-    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-sfinae-incomplete")
   ];
 
   doInstallCheck = canExecute;
