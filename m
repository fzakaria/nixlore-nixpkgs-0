From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/73] haskellPackages.beam-duckdb: disable Apache Iceberg tests
Date: Fri, 17 Apr 2026 12:29:35 +0000
Message-ID: <510883.patch.09a8cc955c5f@nixpkgs.nixlore.dev>
In-Reply-To: <510883@nixpkgs.nixlore.dev>
References: <510883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510883/commits/09a8cc955c5f28311bed5022dc12ec8e25a7e991
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apache Iceberg is not packaged and not part of pkgs.duckdb
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c4c0a8ac03ee..86b5978177e6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2083,6 +2083,14 @@ with haskellLib;
     jailbreak = true;
   } super.feed;
 
+  # 2026-04-14: Apache Iceberg not included in pkgs.duckdb and not packaged
+  beam-duckdb = overrideCabal (drv: {
+    testFlags = (drv.testFlags or [ ]) ++ [
+      "--pattern"
+      "!/Iceberg/"
+    ];
+  }) super.beam-duckdb;
+
   # 2026-03-25: one test fails
   # https://github.com/Tritlo/duckdb-haskell/issues/8
   # TODO: remove after PR https://github.com/Tritlo/duckdb-haskell/pull/9 is merged
