From: "dmkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmsx: patch view operator for gcc14+
Date: Fri, 12 Sep 2025 10:30:56 +0000
Message-ID: <442333.patch.75f83d9514b1@nixpkgs.nixlore.dev>
In-Reply-To: <442333@nixpkgs.nixlore.dev>
References: <442333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442333/commits/75f83d9514b169d29929663c007e48e6131e1f32
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmsx/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/op/openmsx/package.nix b/pkgs/by-name/op/openmsx/package.nix
index c396baa4cb7d..627f69585683 100644
--- a/pkgs/by-name/op/openmsx/package.nix
+++ b/pkgs/by-name/op/openmsx/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch2,
   fetchFromGitHub,
   pkg-config,
   SDL2,
@@ -32,6 +33,14 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "fix_view_operator.patch";
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/fix_view_operator.patch?h=openmsx&id=aa63ce478c7f528d60b79bcf4c9427101caa3b94";
+      hash = "sha256-3wmUJQrM5P3zfFJt+HF32AchNSqCgFTnQ508Bztg4uA=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     python3
