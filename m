From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnumeric: patch CVE-2026-97222
Date: Fri, 25 Sep 2026 20:14:17 +0000
Message-ID: <566943.patch.f24f9b86a278@nixpkgs.nixlore.dev>
In-Reply-To: <566943@nixpkgs.nixlore.dev>
References: <566943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566943/commits/f24f9b86a2780c87be28108e25c8310a642f2c8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #567120
---
 pkgs/by-name/gn/gnumeric/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/gn/gnumeric/package.nix b/pkgs/by-name/gn/gnumeric/package.nix
index 1411462bdee8..e416611939e9 100644
--- a/pkgs/by-name/gn/gnumeric/package.nix
+++ b/pkgs/by-name/gn/gnumeric/package.nix
@@ -17,6 +17,7 @@
   autoreconfHook,
   gtk-doc,
   fetchFromGitLab,
+  fetchpatch,
   gettext,
   yelp-tools,
 }:
@@ -36,6 +37,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-vMXT0KhzQqjyovZAP4Uh27mWsmRz+21p4PAdJJYMhoc=";
   };
 
+  patches = [
+    # This commit should get included in the next release.
+    (fetchpatch {
+      name = "CVE-2026-97222.patch";
+      url = "https://gitlab.gnome.org/GNOME/gnumeric/-/commit/bc1dee29525933994181fb2307d6ad584de6040d.diff";
+      hash = "sha256-8A56BLNgekDOYZnA6WqQiyoC0iJTPJQ8jEPnoKv0OPM=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace configure.ac \
       --replace-fail 'GLIB_COMPILE_RESOURCES=' 'GLIB_COMPILE_RESOURCES="glib-compile-resources"#'
