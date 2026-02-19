From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] alliance: make use of `sourceRoot`
Date: Thu, 19 Feb 2026 10:52:17 +0000
Message-ID: <492053.patch.f76c53cdef6e@nixpkgs.nixlore.dev>
In-Reply-To: <492053@nixpkgs.nixlore.dev>
References: <492053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492053/commits/f76c53cdef6e32401ab24d5fe8b18723165c27b3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alliance/package.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/al/alliance/package.nix b/pkgs/by-name/al/alliance/package.nix
index a2d43b1f74f9..4fc3b1deb7d0 100644
--- a/pkgs/by-name/al/alliance/package.nix
+++ b/pkgs/by-name/al/alliance/package.nix
@@ -14,20 +14,18 @@
   libtool,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "alliance";
   version = "unstable-2025-02-24";
 
-  src =
-    let
-      src = fetchFromGitHub {
-        owner = "lip6";
-        repo = "alliance";
-        rev = "a8502d32df0a4ad1bd29ab784c4332319669ecd2";
-        hash = "sha256-b2uaYZEzHMB3qCMRVANNnjTxr6OYb1Unswxjq5knYzM=";
-      };
-    in
-    "${src}/alliance/src";
+  src = fetchFromGitHub {
+    owner = "lip6";
+    repo = "alliance";
+    rev = "a8502d32df0a4ad1bd29ab784c4332319669ecd2";
+    hash = "sha256-b2uaYZEzHMB3qCMRVANNnjTxr6OYb1Unswxjq5knYzM=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/alliance/src";
 
   nativeBuildInputs = [
     libtool
@@ -77,4 +75,4 @@ stdenv.mkDerivation {
     maintainers = [ ];
     platforms = with lib.platforms; linux;
   };
-}
+})
