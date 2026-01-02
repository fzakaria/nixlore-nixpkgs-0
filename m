From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] picat: Fix build with GCC 15
Date: Fri, 02 Jan 2026 05:37:22 +0000
Message-ID: <476128.patch.6c51b1c397d6@nixpkgs.nixlore.dev>
In-Reply-To: <476128@nixpkgs.nixlore.dev>
References: <476128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476128/commits/6c51b1c397d635b5cf58b7bc31b9405ae1518183
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/pi/picat/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/pi/picat/package.nix b/pkgs/by-name/pi/picat/package.nix
index 839161187d46..6d6ce810b6b3 100644
--- a/pkgs/by-name/pi/picat/package.nix
+++ b/pkgs/by-name/pi/picat/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   zlib,
 }:
 
@@ -14,6 +15,15 @@ stdenv.mkDerivation {
     hash = "sha256-H+aFmagdb7jU4LZCYrNPa4ZWVB1ziiJHrUe4b1ImWks=";
   };
 
+  patches = [
+    # Fix build with GCC 15
+    # https://github.com/picat-lang/Picat/pull/1
+    (fetchpatch {
+      url = "https://github.com/picat-lang/Picat/commit/c50265dc565f1637e3d22c92b4bf9c4c79d57a03.patch";
+      hash = "sha256-21F35CVNgX4Zj0pK0zUyJaVpK0e399lQXD7vQf7GXgQ=";
+    })
+  ];
+
   buildInputs = [ zlib ];
 
   env.ARCH =
