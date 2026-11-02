From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanodbc: fix build with Clang
Date: Mon, 02 Nov 2026 03:47:57 +0000
Message-ID: <582077.patch.a4c4434a234a@nixpkgs.nixlore.dev>
In-Reply-To: <582077@nixpkgs.nixlore.dev>
References: <582077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582077/commits/a4c4434a234af9e797e33e1dd76a052c0d3d6d11
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/by-name/na/nanodbc/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/na/nanodbc/package.nix b/pkgs/by-name/na/nanodbc/package.nix
index b8016acb9509..13539fc07e08 100644
--- a/pkgs/by-name/na/nanodbc/package.nix
+++ b/pkgs/by-name/na/nanodbc/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   catch2,
   cmake,
   unixodbc,
@@ -18,6 +19,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-dVUOwA7LfLqcQq2nc6OAha0krmgTy5RUHupBVrNdo4g=";
   };
 
+  patches = [
+    # Include cstdint with Clang instead of relying on transitive includes.
+    (fetchpatch {
+      url = "https://github.com/nanodbc/nanodbc/commit/64282577ec0005094c6df186bc424f1d2fab19a0.patch";
+      hash = "sha256-KQE1u+yUAPgVqov2xDJf6nh+A8egMqqPcDdnw6WpPpY=";
+    })
+  ];
+
   postPatch = ''
     cp ${catch2}/include/catch2/catch.hpp test/catch/catch.hpp
 
