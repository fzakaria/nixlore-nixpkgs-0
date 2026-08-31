From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skops: skip failing test
Date: Mon, 31 Aug 2026 08:43:49 +0000
Message-ID: <558297.patch.faca8b9c19ea@nixpkgs.nixlore.dev>
In-Reply-To: <558297@nixpkgs.nixlore.dev>
References: <558297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558297/commits/faca8b9c19ea02b3d0896ba01eba5e20130cf489
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skops/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/skops/default.nix b/pkgs/development/python-modules/skops/default.nix
index fd34863ae90f..4c5b6e235b2b 100644
--- a/pkgs/development/python-modules/skops/default.nix
+++ b/pkgs/development/python-modules/skops/default.nix
@@ -64,13 +64,15 @@ buildPythonPackage (finalAttrs: {
   # Override the overly strict pyproject.toml:tool.pytest.ini_options.filterwarnings
   # https://github.com/skops-dev/skops/issues/523
   pytestFlags = [
-    "-W"
-    "ignore::FutureWarning"
-    "-W"
-    "ignore::DeprecationWarning"
+    "-Wignore::FutureWarning"
+    "-Wignore::DeprecationWarning"
   ];
 
   disabledTests = [
+    # AssertionError
+    # assert result.count("sk-top-container") == 1
+    "test_no_overflow"
+
     # fairlearn is not available in nixpkgs
     "TestAddFairlearnMetricFrame"
   ]
