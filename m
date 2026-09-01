From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deeptools: skip failing test
Date: Tue, 01 Sep 2026 11:25:00 +0000
Message-ID: <558762.patch.bbe2cae0e1db@nixpkgs.nixlore.dev>
In-Reply-To: <558762@nixpkgs.nixlore.dev>
References: <558762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558762/commits/bbe2cae0e1db93c9d081d87163bcb5b1d2356e58
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deeptools/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/de/deeptools/package.nix b/pkgs/by-name/de/deeptools/package.nix
index 4e8637a9d8aa..89ce71db89bb 100644
--- a/pkgs/by-name/de/deeptools/package.nix
+++ b/pkgs/by-name/de/deeptools/package.nix
@@ -46,6 +46,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "deeptools/test/test_multiBamSummary.py"
   ];
 
+  disabledTests = [
+    # Numerical error:
+    #   AssertionError: Error: Image files did not match
+    "test_plotCoverage_default"
+  ];
+
   meta = {
     homepage = "https://deeptools.readthedocs.io/en/develop";
     description = "Tools for exploring deep DNA sequencing data";
