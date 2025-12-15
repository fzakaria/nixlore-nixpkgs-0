From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fastjet: 3.4.3 -> 3.5.1
Date: Mon, 15 Dec 2025 21:18:48 +0000
Message-ID: <471154.patch.722c56ad90c9@nixpkgs.nixlore.dev>
In-Reply-To: <471154@nixpkgs.nixlore.dev>
References: <471154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471154/commits/722c56ad90c9c53f5c45f1725b306fa99b76724e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastjet/package.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/fa/fastjet/package.nix b/pkgs/by-name/fa/fastjet/package.nix
index 2f165241ff7a..565075e7c622 100644
--- a/pkgs/by-name/fa/fastjet/package.nix
+++ b/pkgs/by-name/fa/fastjet/package.nix
@@ -2,37 +2,32 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   python ? null,
   withPython ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastjet";
-  version = "3.4.3";
+  version = "3.5.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchurl {
     url = "https://fastjet.fr/repo/fastjet-${finalAttrs.version}.tar.gz";
-    hash = "sha256-zBdUcb+rhla4xhg6jl6a0F1fdQbkbzISqagjCQW49qM=";
+    hash = "sha256-mkFUFj5yBB3uP93pyyToFGJeF4CRqHNKatU3XlNxtCM=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://gitlab.com/fastjet/fastjet/-/commit/57ff0184c7cf578bbcdee3667aeaa64288cbae1a.diff";
-      hash = "sha256-uz8q7s+YAmbB4oXB+wyaSLo4gWSbEEPdATGDBrxT0vg=";
-    })
-  ];
-
   postPatch = ''
     patchShebangs --build fastjet-config.in
   '';
 
-  buildInputs = lib.optional withPython python;
+  nativeBuildInputs = lib.optionals withPython [ python ];
 
   configureFlags = [
     "--enable-allcxxplugins"
   ]
-  ++ lib.optional withPython "--enable-pyext";
+  ++ lib.optionals withPython [ "--enable-pyext" ];
 
   enableParallelBuilding = true;
 
