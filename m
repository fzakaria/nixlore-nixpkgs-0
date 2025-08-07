From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] osqp: use our qdldl src
Date: Thu, 07 Aug 2025 08:05:46 +0000
Message-ID: <431680.patch.c489b3928482@nixpkgs.nixlore.dev>
In-Reply-To: <431680@nixpkgs.nixlore.dev>
References: <431680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431680/commits/c489b3928482d673ba83e49ebbfed1d4b86fdb5c
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This use `qdldl.src` in osqp `FetchContent` for now.

Attempts to improve that upstream were tried
(https://github.com/osqp/osqp/pull/567), but are not ready yet.
---
 pkgs/by-name/os/osqp/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/os/osqp/package.nix b/pkgs/by-name/os/osqp/package.nix
index 8cd284c3b3b6..a3da73c31ddf 100644
--- a/pkgs/by-name/os/osqp/package.nix
+++ b/pkgs/by-name/os/osqp/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  qdldl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,7 +17,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-BOAytzJzHcggncQzeDrXwJOq8B3doWERJ6CKIVg1yJY=";
   };
 
+  postPatch = ''
+    substituteInPlace algebra/_common/lin_sys/qdldl/qdldl.cmake --replace-fail \
+      "GIT_REPOSITORY https://github.com/osqp/qdldl.git" \
+      "URL ${qdldl.src}"
+  '';
+
   nativeBuildInputs = [ cmake ];
+  propagatedBuildInputs = [ qdldl ];
 
   meta = {
     description = "Quadratic programming solver using operator splitting";
