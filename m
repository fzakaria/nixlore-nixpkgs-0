From: "Luca Ruperto" <lukelr2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] appimageTools.wrapType2: support fnOrAttrs
Date: Wed, 13 May 2026 09:27:12 +0000
Message-ID: <519730.patch.c130b8b59395@nixpkgs.nixlore.dev>
In-Reply-To: <519730@nixpkgs.nixlore.dev>
References: <519730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519730/commits/c130b8b59395eb131cba41351c5ecef522601cf5
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 2ca83c4fe503..2488fbb8c0bc 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -80,11 +80,11 @@ rec {
     );
 
   wrapType2 =
-    args@{
-      src,
-      extraPkgs ? pkgs: [ ],
-      ...
-    }:
+    fnOrAttrs:
+    let
+      args = (lib.fix (lib.toFunction fnOrAttrs));
+      extraPkgs = args.extraPkgs or (pkgs: [ ]);
+    in
     wrapAppImage (
       args
       // {
