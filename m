From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gparted: make runtime tools overridable
Date: Sat, 27 Dec 2025 00:12:59 +0000
Message-ID: <474460.patch.7d8a2e4d91a5@nixpkgs.nixlore.dev>
In-Reply-To: <474460@nixpkgs.nixlore.dev>
References: <474460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474460/commits/7d8a2e4d91a5dcf34a50e9f8035a78f81e0adfe0
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gparted/package.nix | 36 ++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/gp/gparted/package.nix b/pkgs/by-name/gp/gparted/package.nix
index 37948bc4807a..14e5c51f4eee 100644
--- a/pkgs/by-name/gp/gparted/package.nix
+++ b/pkgs/by-name/gp/gparted/package.nix
@@ -16,13 +16,14 @@
   gpart,
   hdparm,
   procps,
-  util-linuxMinimal,
   polkit,
   wrapGAppsHook3,
   replaceVars,
   mtools,
-  dosfstools,
   xhost,
+  dosfstools,
+  e2fsprogs,
+  util-linuxMinimal,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -65,6 +66,12 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook3
   ];
 
+  runtimeDeps = [
+    dosfstools
+    e2fsprogs
+    util-linuxMinimal
+  ];
+
   preConfigure = ''
     # For ITS rules
     addToSearchPath "XDG_DATA_DIRS" "${polkit.out}/share"
@@ -73,18 +80,19 @@ stdenv.mkDerivation (finalAttrs: {
   preFixup = ''
     gappsWrapperArgs+=(
        --prefix PATH : "${
-         lib.makeBinPath [
-           gpart
-           hdparm
-           util-linuxMinimal
-           procps
-           coreutils
-           gnused
-           gnugrep
-           mtools
-           dosfstools
-           xhost
-         ]
+         lib.makeBinPath (
+           [
+             gpart
+             hdparm
+             procps
+             coreutils
+             gnused
+             gnugrep
+             mtools
+             xhost
+           ]
+           ++ finalAttrs.runtimeDeps
+         )
        }"
     )
   '';
