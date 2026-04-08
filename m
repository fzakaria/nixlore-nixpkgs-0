From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jwhois: fix build with gcc15
Date: Wed, 08 Apr 2026 17:56:30 +0000
Message-ID: <508021.patch.63e81d508c89@nixpkgs.nixlore.dev>
In-Reply-To: <508021@nixpkgs.nixlore.dev>
References: <508021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508021/commits/63e81d508c8924004b9312b304d69cfb0d5ccefe
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwhois/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/jw/jwhois/package.nix b/pkgs/by-name/jw/jwhois/package.nix
index a4f0de644ef2..c5f3730375c7 100644
--- a/pkgs/by-name/jw/jwhois/package.nix
+++ b/pkgs/by-name/jw/jwhois/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   lynx,
 }:
 
@@ -17,6 +18,10 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./connect.patch
     ./service-name.patch
+    (fetchpatch {
+      url = "https://src.fedoraproject.org/rpms/jwhois/raw/422e2326397c7a48df61acb8ef649864a874272b/f/jwhois-4.0-gcc15-fix.patch";
+      hash = "sha256-bBZk2GUu8Y66u4u+zJxY/fxzzc2y17ECEJO6uNz9ngw=";
+    })
   ];
 
   postPatch = ''
