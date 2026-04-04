From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haskellPackages.beam-duckdb: disable problematic test
Date: Sat, 04 Apr 2026 03:54:31 +0000
Message-ID: <506489.patch.85b05720d343@nixpkgs.nixlore.dev>
In-Reply-To: <506489@nixpkgs.nixlore.dev>
References: <506489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489/commits/85b05720d343d47de92deda68dc6fc8f57fe4406
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apache iceberg doesn't come installed and can't be installed in sandbox
---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e7b26d28849c..c523f2b97366 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2096,6 +2096,15 @@ with haskellLib;
     jailbreak = true;
   } super.feed;
 
+  # 2026-04-14: Apache Iceberg not included in NixOS duckdb
+  # and there's no way to download it in sandbox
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
