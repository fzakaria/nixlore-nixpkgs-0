From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo: enable __structuredAttrs, fix build
Date: Sat, 01 Aug 2026 22:33:55 +0000
Message-ID: <548247.patch.d31247c4481e@nixpkgs.nixlore.dev>
In-Reply-To: <548247@nixpkgs.nixlore.dev>
References: <548247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548247/commits/d31247c4481e75052134a4d80b4c328560907382
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exo/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index d8acacd3973a..080fc9d3c42d 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -29,8 +29,12 @@ let
 
   pyo3-bindings = python3Packages.buildPythonPackage (finalAttrs: {
     pname = "exo-pyo3-bindings";
-    inherit version src;
+    # Check version in
+    # https://github.com/exo-explore/exo/blob/v<EXO_VERSION>/rust/exo_pyo3_bindings/pyproject.toml
+    version = "0.2.1";
+    inherit src;
     pyproject = true;
+    __structuredAttrs = true;
 
     buildAndTestSubdir = "rust/exo_pyo3_bindings";
 
@@ -54,6 +58,7 @@ let
   dashboard = buildNpmPackage (finalAttrs: {
     pname = "exo-dashboard";
     inherit src version;
+    __structuredAttrs = true;
 
     sourceRoot = "${finalAttrs.src.name}/dashboard";
     npmDepsFetcherVersion = 3;
@@ -73,6 +78,7 @@ in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "exo";
   pyproject = true;
+  __structuredAttrs = true;
 
   inherit version src;
 
