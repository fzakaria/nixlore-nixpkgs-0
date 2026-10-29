From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.polar: fix forced system dependencies
Date: Thu, 29 Oct 2026 21:06:40 +0000
Message-ID: <580676.patch.38ed9802ed2a@nixpkgs.nixlore.dev>
In-Reply-To: <580676@nixpkgs.nixlore.dev>
References: <580676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580676/commits/38ed9802ed2ac3aa8c059d5933a888095f136493
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/polars/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index 704524ce7bba..2a66d91af752 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -20,8 +20,7 @@
   mimalloc,
   jemalloc,
   rust-jemalloc-sys,
-  # Another alternative is to try `mimalloc`
-  polarsMemoryAllocator ? mimalloc, # polarsJemalloc,
+  polarsMemoryAllocator ? polarsJemalloc, # mimalloc (see meta.problems),
   polarsJemalloc ?
     let
       jemalloc' = rust-jemalloc-sys.override {
@@ -82,6 +81,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    # The mimalloc work-around doesn't seem to work.
+    # runtime paths do not list mimalloc, and jemalloc is
+    # compiled & used regardless.
     polarsMemoryAllocator
     (pkgs.__splicedPackages.zstd or pkgs.zstd)
   ];
@@ -297,5 +299,8 @@ buildPythonPackage (finalAttrs: {
     ];
     mainProgram = "polars";
     platforms = lib.platforms.all;
+  }
+  // lib.optionalAttrs (polarsMemoryAllocator.pname == "mimalloc") {
+    problems.brokenMimalloc = "mimalloc polarsMemoryAllocator does not actually link mimalloc.";
   };
 })
