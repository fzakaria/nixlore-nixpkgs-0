From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] buildGoModule: use tags to devendor common system libs
Date: Wed, 25 Nov 2026 05:03:18 +0000
Message-ID: <592823.patch.15450d364874@nixpkgs.nixlore.dev>
In-Reply-To: <592823@nixpkgs.nixlore.dev>
References: <592823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592823/commits/15450d364874bcce332a1196ab9d36bf5f70b1cc
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar in idea to The Great Rust Devendoring.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/build-support/go/module.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 3c029a3c739c..b43fdaa5b550 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -255,6 +255,14 @@ lib.extendMkDerivation {
             fi
             cd "$modRoot"
           ''
+          # https://github.com/DataDog/zstd/blob/b46aeb3bb69844d56ae93251fdef6be87223f769/external_zstd.go
+          # https://github.com/duckdb/duckdb-go-bindings/blob/8220f278910d9a2a9897521958829e9cf9e4d3b2/cgo_dynamic.go
+          # https://github.com/mattn/go-sqlite3/blob/8ff398bed68d13ffdacad010ad6f65c6993de6b2/sqlite3_libsqlite3.go
+          + ''
+            if [[ -z "''${dontGoUseSystemLibs-}" ]]; then
+              appendToVar tags external_libzstd duckdb_use_lib libsqlite3
+            fi
+          ''
           + lib.optionalString (finalAttrs.vendorHash != null) ''
             ${
               if finalAttrs.proxyVendor then
