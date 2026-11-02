From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.polars: use system aws-lc
Date: Mon, 02 Nov 2026 00:23:31 +0000
Message-ID: <582022.patch.7d7dfcaa0fe3@nixpkgs.nixlore.dev>
In-Reply-To: <582022@nixpkgs.nixlore.dev>
References: <582022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582022/commits/7d7dfcaa0fe3446c07ad425bf8140db0c897fb6a
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/polars/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index f7854047afd8..bf0820bcff54 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -22,6 +22,7 @@
   jemalloc,
   rust-jemalloc-sys,
   polarsMemoryAllocator ? polarsJemalloc, # mimalloc (see meta.problems),
+  aws-lc,
   polarsJemalloc ?
     let
       jemalloc' = rust-jemalloc-sys.override {
@@ -92,6 +93,7 @@ buildPythonPackage.override { stdenv = stdenv'; } (finalAttrs: {
     # compiled & used regardless.
     polarsMemoryAllocator
     (pkgs.__splicedPackages.zstd or pkgs.zstd)
+    aws-lc
   ];
 
   env = {
