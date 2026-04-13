From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] parted: 3.6 -> 3.7
Date: Mon, 13 Apr 2026 04:06:11 +0000
Message-ID: <509452.patch.0f21f18c7852@nixpkgs.nixlore.dev>
In-Reply-To: <509452@nixpkgs.nixlore.dev>
References: <509452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509452/commits/0f21f18c78527405aa8db83457a634b18ea600c4
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://savannah.gnu.org/news/?id=10879
Diff: https://cgit.git.savannah.gnu.org/cgit/parted.git/diff/?id=v3.7&id2=v3.6
---
 pkgs/by-name/pa/parted/package.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pa/parted/package.nix b/pkgs/by-name/pa/parted/package.nix
index 60584013714f..6b8ecf1280fc 100644
--- a/pkgs/by-name/pa/parted/package.nix
+++ b/pkgs/by-name/pa/parted/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
+  pkg-config,
   lvm2,
   libuuid,
   gettext,
@@ -18,22 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "parted";
-  version = "3.6";
+  version = "3.7";
 
   src = fetchurl {
     url = "mirror://gnu/parted/parted-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-O0Pb4zzKD5oYYB66tWt4UrEo7Bo986mzDM3l5zNZ5hI=";
+    sha256 = "sha256-AI3ldWGk88JaBkjmbtEeezC+STiJtkM0ptcPLBlR73s=";
   };
 
-  patches = [
-    # Fix the build against C23 compilers (like gcc-15):
-    (fetchpatch {
-      name = "c23.patch";
-      url = "https://git.savannah.gnu.org/gitweb/?p=parted.git;a=patch;h=16343bda6ce0d41edf43f8dac368db3bbb63d271";
-      hash = "sha256-8FgnwMrzMHPZNU+b/mRHCSu8sn6H7GhVLIhMUel40Hk=";
-    })
-  ];
-
   outputs = [
     "out"
     "dev"
@@ -52,6 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (gettext != null) gettext
   ++ lib.optional (lvm2 != null) lvm2;
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
   configureFlags =
     (if (readline != null) then [ "--with-readline" ] else [ "--without-readline" ])
     ++ lib.optional (lvm2 == null) "--disable-device-mapper"
