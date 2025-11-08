From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xkeyboard-config: 2.45 -> 2.46
Date: Sat, 08 Nov 2025 22:29:33 +0000
Message-ID: <459886.patch.2a40420e0468@nixpkgs.nixlore.dev>
In-Reply-To: <459886@nixpkgs.nixlore.dev>
References: <459886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459886/commits/2a40420e0468e1442cde730e1cb3edf19cba2f65
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xk/xkeyboard-config/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/xk/xkeyboard-config/package.nix b/pkgs/by-name/xk/xkeyboard-config/package.nix
index 666de77d7b00..918b2064e007 100644
--- a/pkgs/by-name/xk/xkeyboard-config/package.nix
+++ b/pkgs/by-name/xk/xkeyboard-config/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch2,
   pkg-config,
   meson,
   ninja,
@@ -14,23 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xkeyboard-config";
-  version = "2.45";
+  version = "2.46";
 
   src = fetchurl {
     url = "mirror://xorg/individual/data/xkeyboard-config/xkeyboard-config-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Fp4HWpLZV6V3h8GZ6E41nfKTG3GWwcW0o9V27mI1qHw=";
+    hash = "sha256-EMWCGPtg0I+x97MDBN6zukdhMZWqigioHxlyd1zMNkA=";
   };
 
-  patches = [
-    # Patch that reverts a commit in 2.45 that broke the us-mac keyboard layout.
-    # Remove when 2.46 is released.
-    # https://github.com/NixOS/nixpkgs/issues/426375
-    (fetchpatch2 {
-      url = "https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config/-/commit/11dbaeb23d06c0d21efe538c90b44ffc8fc3a071.patch";
-      hash = "sha256-qZkO1GQvbtTFeXqCuA7bjgQX5jq9c+LiKa/ziP1w2sI=";
-    })
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [
