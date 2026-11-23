From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] dwm: enable strictDeps, structuredAttrs
Date: Mon, 23 Nov 2026 21:26:26 +0000
Message-ID: <592270.patch.6de0cafa11af@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/6de0cafa11af184c2c2c230e019feaeb5aa725fb
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwm/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/dw/dwm/package.nix b/pkgs/by-name/dw/dwm/package.nix
index c5200a40e016..410d02f4cf80 100644
--- a/pkgs/by-name/dw/dwm/package.nix
+++ b/pkgs/by-name/dw/dwm/package.nix
@@ -34,14 +34,15 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ extraLibs;
 
-  preBuild = ''
-    makeFlagsArray+=(
-      "PREFIX=$out"
-      "CC=$CC"
-      ${lib.optionalString stdenv.hostPlatform.isStatic ''
-        LDFLAGS="$(${stdenv.cc.targetPrefix}pkg-config --static --libs x11 xinerama xft)"
-      ''}
-    )
+  strictDeps = true;
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "CC:=$(CC)"
+  ];
+
+  preBuild = lib.optionalString stdenv.hostPlatform.isStatic ''
+    makeFlags+=(LDFLAGS="$(${stdenv.cc.targetPrefix}pkg-config --static --libs x11 xinerama xft)")
   '';
 
   # Allow users set their own list of patches
@@ -59,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     url = "git://git.suckless.org/dwm";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://dwm.suckless.org/";
     description = "Extremely fast, small, and dynamic window manager for X";
