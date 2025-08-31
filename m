From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch: fix patch hash instability by using fetchpatch
Date: Sun, 31 Aug 2025 17:54:11 +0000
Message-ID: <438974.patch.78c9d3119d9d@nixpkgs.nixlore.dev>
In-Reply-To: <438974@nixpkgs.nixlore.dev>
References: <438974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438974/commits/78c9d3119d9d2affc5ad62d8685eab063e339b95
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hash of cmake-build-preserve-PYTHONPATH changed overnight due to
a known issue where index … lines that fetchpatch2 preserves
can change.
---
 pkgs/development/python-modules/torch/source/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 33ada3baab2c..6dc35b8e6165 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -4,7 +4,7 @@
   pkgs,
   fetchFromGitHub,
   fetchFromGitLab,
-  fetchpatch2,
+  fetchpatch,
   git-unroll,
   buildPythonPackage,
   python,
@@ -301,10 +301,10 @@ buildPythonPackage rec {
 
     # Do not override PYTHONPATH, otherwise, the build fails with:
     # ModuleNotFoundError: No module named 'typing_extensions'
-    (fetchpatch2 {
+    (fetchpatch {
       name = "cmake-build-preserve-PYTHONPATH";
       url = "https://github.com/pytorch/pytorch/commit/231c72240d80091f099c95e326d3600cba866eee.patch";
-      hash = "sha256-7f9qtr7ljqjKdj3DqpcCTS0/Hr2AwOzOl/HA88yU3zI=";
+      hash = "sha256-BBCjxzz2TUkx4nXRyRILA82kMwyb/4+C3eOtYqf5dhk=";
     })
   ]
   ++ lib.optionals cudaSupport [
