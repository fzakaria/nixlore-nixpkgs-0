From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tiler: fix build
Date: Sun, 05 Oct 2025 16:02:52 +0000
Message-ID: <448896.patch.d23ffcbb2f73@nixpkgs.nixlore.dev>
In-Reply-To: <448896@nixpkgs.nixlore.dev>
References: <448896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448896/commits/d23ffcbb2f739a4e6659d3c59ef6fbaceed2e242
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tiler/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/python-modules/tiler/default.nix b/pkgs/development/python-modules/tiler/default.nix
index 16dc515e04f2..8e4a1c7cea40 100644
--- a/pkgs/development/python-modules/tiler/default.nix
+++ b/pkgs/development/python-modules/tiler/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  fetchpatch,
   fetchPypi,
   setuptools,
   setuptools-scm,
@@ -21,15 +20,6 @@ buildPythonPackage rec {
     hash = "sha256-ps0uHgzPa+ZoXXrB+0gfuVIEBUNmym/ym6xCxiyHhxA=";
   };
 
-  patches = [
-    # https://github.com/the-lay/tiler/pull/24
-    (fetchpatch {
-      name = "unpin-setuptools-scm-dependency.patch";
-      url = "https://github.com/the-lay/tiler/commit/7a9f7e32c5f9c263c1ae28bfd19c7539556684cb.patch";
-      hash = "sha256-TMr3LJtiKUxJv2pAzAd8CWs3AtWsF0YS79NzKBN5TKM=";
-    })
-  ];
-
   nativeBuildInputs = [
     setuptools
     setuptools-scm
