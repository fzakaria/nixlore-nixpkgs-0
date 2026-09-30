From: "Edoardo Signorini" <mail@edoars.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brial: fix build with gcc 16
Date: Wed, 30 Sep 2026 14:49:52 +0000
Message-ID: <568687.patch.d922ce525097@nixpkgs.nixlore.dev>
In-Reply-To: <568687@nixpkgs.nixlore.dev>
References: <568687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568687/commits/d922ce5250970d0e16b9fcff7adb3c4cf6a96517
X-GitHub-Login: edoars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brial/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brial/package.nix b/pkgs/by-name/br/brial/package.nix
index b58e1b87e497..cba9ebbe56f0 100644
--- a/pkgs/by-name/br/brial/package.nix
+++ b/pkgs/by-name/br/brial/package.nix
@@ -2,13 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   autoreconfHook,
   pkg-config,
   boost,
   m4ri,
   gd,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   version = "1.2.15";
   pname = "brial";
@@ -20,6 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-I8p2jdc2/oq9piy1QvNl+N0+MHDE5Xv1kawkRTjrWSU=";
   };
 
+  patches = [
+    # https://github.com/BRiAl/BRiAl/pull/64
+    (fetchpatch {
+      url = "https://github.com/BRiAl/BRiAl/commit/df5b4fd300cdbdd4cda920a27fdc5257f3cfea26.patch";
+      hash = "sha256-MwpXTmK+3hJB/J7V8iHPfgyrxc/s9LhHgkAZDq7wZb0=";
+    })
+  ];
+
   # FIXME package boost-test and enable checks
   doCheck = false;
 
