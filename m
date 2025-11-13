From: "Kisel13" <aleksei201122@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhythmbox: Drop released patch
Date: Thu, 13 Nov 2025 15:05:49 +0000
Message-ID: <461274.patch.1649f01a36a9@nixpkgs.nixlore.dev>
In-Reply-To: <461274@nixpkgs.nixlore.dev>
References: <461274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461274/commits/1649f01a36a9cad426ccc79bf8c2189d97086b24
X-GitHub-Login: Kisel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.4.9 was bumped via master branch but the patch was added via wip-gnome
branch. The merge causes the build failure.
---
 pkgs/by-name/rh/rhythmbox/package.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/by-name/rh/rhythmbox/package.nix b/pkgs/by-name/rh/rhythmbox/package.nix
index 0bf1975d4074..bab589215c2a 100644
--- a/pkgs/by-name/rh/rhythmbox/package.nix
+++ b/pkgs/by-name/rh/rhythmbox/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchurl,
-  fetchpatch,
   pkg-config,
   meson,
   ninja,
@@ -47,15 +46,6 @@ stdenv.mkDerivation rec {
     sha256 = "5CKRoY33oh/+azUr9z8F1+KYu04FvOWWf5jujO5ECPE=";
   };
 
-  patches = [
-    # Add support for girepository 2.0
-    # https://gitlab.gnome.org/GNOME/rhythmbox/-/issues/2113
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/rhythmbox/-/commit/0cc5960f8ae516967515554eaa89faa9796701c5.patch";
-      hash = "sha256-IAOaQBDCyRkzzrxwdYQKm8Si8sn5yeBFWqKbe5mUU6k=";
-    })
-  ];
-
   postPatch = ''
     # We backported girepository-2.0 support to libpeas 1.36
     substituteInPlace meson.build \
