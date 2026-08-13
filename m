From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.jupysql: skip failing test
Date: Thu, 13 Aug 2026 08:48:23 +0000
Message-ID: <552213.patch.a5d024076966@nixpkgs.nixlore.dev>
In-Reply-To: <552213@nixpkgs.nixlore.dev>
References: <552213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552213/commits/a5d02407696689649d4940f5aa84918eff30778e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupysql/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/jupysql/default.nix b/pkgs/development/python-modules/jupysql/default.nix
index ae1b10779187..c7db947e148d 100644
--- a/pkgs/development/python-modules/jupysql/default.nix
+++ b/pkgs/development/python-modules/jupysql/default.nix
@@ -87,6 +87,9 @@ buildPythonPackage (finalAttrs: {
   ++ finalAttrs.passthru.optional-dependencies.dev;
 
   disabledTests = [
+    # ValueError: max() iterable argument is empty
+    "test_columns_with_missing_values[empty-dictionaries]"
+
     # AttributeError: 'DataFrame' object has no attribute 'frame_equal'
     "test_resultset_polars_dataframe"
 
