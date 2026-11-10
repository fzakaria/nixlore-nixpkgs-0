From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faiss: 1.15.1 -> 1.16.0
Date: Tue, 10 Nov 2026 16:47:30 +0000
Message-ID: <586246.patch.7d649494d17a@nixpkgs.nixlore.dev>
In-Reply-To: <586246@nixpkgs.nixlore.dev>
References: <586246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586246/commits/7d649494d17ae19932664f220e45cdda752bda72
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebookresearch/faiss/compare/v1.15.1...v1.16.0

Changelog: https://github.com/facebookresearch/faiss/blob/v1.16.0/CHANGELOG.md
---
 pkgs/by-name/fa/faiss/package.nix                | 4 ++--
 pkgs/development/python-modules/faiss/pytest.nix | 9 ++++++++-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/faiss/package.nix b/pkgs/by-name/fa/faiss/package.nix
index 31470674bf91..0b8e79d06173 100644
--- a/pkgs/by-name/fa/faiss/package.nix
+++ b/pkgs/by-name/fa/faiss/package.nix
@@ -42,7 +42,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "faiss";
-  version = "1.15.1";
+  version = "1.16.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebookresearch";
     repo = "faiss";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uqP/dygyFGUEXCIYpvUGWC35kPyn7ZsDkNTPU5hwxSk=";
+    hash = "sha256-u1CUvaSOaL0jyFul1NT3ZjB1BhMInaCMYWjanc1kYZ8=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/python-modules/faiss/pytest.nix b/pkgs/development/python-modules/faiss/pytest.nix
index 40b8b5b8351b..db4911bddf99 100644
--- a/pkgs/development/python-modules/faiss/pytest.nix
+++ b/pkgs/development/python-modules/faiss/pytest.nix
@@ -20,8 +20,15 @@ buildPythonPackage {
   dontBuild = true;
   dontInstall = true;
 
+  disabledTestPaths = [
+    # ModuleNotFoundError: No module named 'faiss.faiss_example_external_module'
+    "external_module_test.py"
+
+    # Loads benchs/e_means/dino_data.py, which is outside of src
+    "test_dino_data.py"
+  ]
   # Tests that need GPUs and would fail in the sandbox
-  disabledTestPaths = lib.optionals faiss.cudaSupport [ "test_contrib.py" ];
+  ++ lib.optionals faiss.cudaSupport [ "test_contrib.py" ];
 
   disabledTests = [
     # https://github.com/facebookresearch/faiss/issues/2836
