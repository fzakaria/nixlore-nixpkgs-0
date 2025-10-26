From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/34] libreoffice: lib.flatten map -> lib.concatMap
Date: Sun, 26 Oct 2025 11:12:45 +0000
Message-ID: <455788.patch.3fbfc28b9ae7@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/3fbfc28b9ae7a1659c158d5dbaf61fde09358245
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 213ae69d8f86..22349501701f 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -166,8 +166,8 @@ assert builtins.elem variant [
 
 let
   inherit (lib)
-    flatten
     flip
+    concatMap
     concatMapStrings
     concatStringsSep
     getDev
@@ -249,8 +249,8 @@ let
   # See `postPatch` for details
   kdeDeps = symlinkJoin {
     name = "libreoffice-kde-dependencies-${version}";
-    paths = flatten (
-      map
+    paths =
+      concatMap
         (e: [
           (getDev e)
           (getLib e)
@@ -263,8 +263,7 @@ let
           kdePackages.ki18n
           kdePackages.kio
           kdePackages.kwindowsystem
-        ]
-    );
+        ];
   };
   tarballPath = "external/tarballs";
 
