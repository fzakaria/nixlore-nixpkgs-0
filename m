From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.anndata: 0.12.7 -> 0.13.2
Date: Sat, 18 Jul 2026 15:15:30 +0000
Message-ID: <543253.patch.6d821bb344df@nixpkgs.nixlore.dev>
In-Reply-To: <543253@nixpkgs.nixlore.dev>
References: <543253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543253/commits/6d821bb344df8ec23b2cc1f75a6c4cde69f72f68
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scverse/anndata/compare/0.12.7...0.13.2
Changelog: https://github.com/scverse/anndata/blob/main/docs/release-notes/0.13.2.md
---
 pkgs/development/python-modules/anndata/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/anndata/default.nix b/pkgs/development/python-modules/anndata/default.nix
index 6bd4467dac3a..d7da71cefa30 100644
--- a/pkgs/development/python-modules/anndata/default.nix
+++ b/pkgs/development/python-modules/anndata/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
 
   # build-system
   hatch-vcs,
@@ -16,9 +17,8 @@
   pandas,
   scipy,
   scverse-misc,
-  zarr,
-  pythonOlder,
   typing-extensions,
+  zarr,
 
   # tests
   awkward,
@@ -144,10 +144,10 @@ buildPythonPackage (finalAttrs: {
     # Tests that are seemingly broken. See https://github.com/scverse/anndata/issues/2017.
     "test_concat_dask_sparse_matches_memory"
   ];
-
   __darwinAllowLocalNetworking = true;
 
-  doCheck = false; # use passthru.tests instead to prevent circularity with `scanpy`
+  # Use passthru.tests instead to prevent circularity with `scanpy`
+  doCheck = false;
 
   passthru.tests = finalAttrs.finalPackage.overrideAttrs {
     doInstallCheck = true;
