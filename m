From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leela-zero: fix build with boost 1.89
Date: Fri, 17 Apr 2026 08:47:43 +0000
Message-ID: <510821.patch.f7dc9419c432@nixpkgs.nixlore.dev>
In-Reply-To: <510821@nixpkgs.nixlore.dev>
References: <510821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510821/commits/f7dc9419c432d73e3a9011ffe1731d523ce0a72e
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leela-zero/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/leela-zero/package.nix b/pkgs/by-name/le/leela-zero/package.nix
index e07ae368cd5c..be36176e7b87 100644
--- a/pkgs/by-name/le/leela-zero/package.nix
+++ b/pkgs/by-name/le/leela-zero/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchDebianPatch,
   boost,
   cmake,
   libsForQt5,
@@ -10,18 +11,28 @@
   zlib,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "leela-zero";
   version = "0.17-unstable-2023-02-07";
 
   src = fetchFromGitHub {
-    owner = "gcp";
+    owner = "leela-zero";
     repo = "leela-zero";
     rev = "3ee6d20d0b36ae26120331c610926359cc5837de";
     hash = "sha256-JF25y471miw/0b7XXBURzK+4WBwZI5ZUP+36/cZUORo=";
     fetchSubmodules = true;
   };
 
+  patches = [
+    (fetchDebianPatch {
+      pname = finalAttrs.pname;
+      version = "0.17";
+      debianRevision = "1.3";
+      patch = "boost1.90.patch";
+      hash = "sha256-/vnRuRWlZl+pzJvjP6a/A9TaFNuCSkTZkd4h9zvZJis=";
+    })
+  ];
+
   buildInputs = [
     boost
     opencl-headers
@@ -47,4 +58,4 @@ stdenv.mkDerivation {
     ];
     platforms = lib.platforms.linux;
   };
-}
+})
