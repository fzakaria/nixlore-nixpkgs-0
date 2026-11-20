From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vala: use finalAttrs
Date: Fri, 20 Nov 2026 18:37:01 +0000
Message-ID: <590952.patch.22787fdae1ff@nixpkgs.nixlore.dev>
In-Reply-To: <590952@nixpkgs.nixlore.dev>
References: <590952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590952/commits/22787fdae1ff50c489fb05e3426e5b56071a8bf5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vala/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
index 301ae9b10729..127ec93d07c5 100644
--- a/pkgs/development/compilers/vala/default.nix
+++ b/pkgs/development/compilers/vala/default.nix
@@ -42,7 +42,7 @@ let
       disableGraphviz = !withGraphviz;
 
     in
-    stdenv.mkDerivation rec {
+    stdenv.mkDerivation (finalAttrs: {
       pname = "vala";
       inherit version;
 
@@ -51,7 +51,7 @@ let
       };
 
       src = fetchurl {
-        url = "mirror://gnome/sources/vala/${lib.versions.majorMinor version}/vala-${version}.tar.xz";
+        url = "mirror://gnome/sources/vala/${lib.versions.majorMinor finalAttrs.version}/vala-${finalAttrs.version}.tar.xz";
         inherit hash;
       };
 
@@ -108,7 +108,7 @@ let
             let
               roundUpToEven = num: num + lib.mod num 2;
             in
-            "vala_${lib.versions.major version}_${toString (roundUpToEven (lib.toInt (lib.versions.minor version)))}";
+            "vala_${lib.versions.major finalAttrs.version}_${toString (roundUpToEven (lib.toInt (lib.versions.minor finalAttrs.version)))}";
           packageName = "vala";
           freeze = true;
         };
@@ -131,7 +131,7 @@ let
           lib.teams.pantheon
         ];
       };
-    }
+    })
   );
 
 in
