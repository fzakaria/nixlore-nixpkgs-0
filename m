From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poppler: add meta.pkgConfigModules annotation
Date: Fri, 14 Nov 2025 16:26:24 +0000
Message-ID: <461626.patch.2e138ac9365b@nixpkgs.nixlore.dev>
In-Reply-To: <461626@nixpkgs.nixlore.dev>
References: <461626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461626/commits/2e138ac9365b180e5e01a673e12a50bfe758ae2b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/poppler/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index 279ec8500636..e4a63b691829 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -42,6 +42,7 @@
   pdfslicer,
   scribus,
   vips,
+  testers,
 }:
 
 let
@@ -172,6 +173,10 @@ stdenv.mkDerivation (finalAttrs: {
         ;
       gdal = gdal.override { usePoppler = true; };
       python-poppler-qt5 = python3.pkgs.poppler-qt5;
+
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
     };
   };
 
@@ -187,5 +192,10 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ ttuegel ];
     teams = [ lib.teams.freedesktop ];
+    pkgConfigModules = [
+      "poppler"
+    ]
+    ++ lib.optionals (!minimal) [ "poppler-cpp" ]
+    ++ lib.optionals introspectionSupport [ "poppler-glib" ];
   };
 })
