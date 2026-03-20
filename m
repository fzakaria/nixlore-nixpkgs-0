From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] goocanvas_3: avoid using finalAttrs.pname
Date: Fri, 20 Mar 2026 14:14:01 +0000
Message-ID: <501648.patch.6d44d10912a1@nixpkgs.nixlore.dev>
In-Reply-To: <501648@nixpkgs.nixlore.dev>
References: <501648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501648/commits/6d44d10912a1dfb3b9b6597bb4d0c0ad2bd9d106
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a cosmetic change.
---
 pkgs/by-name/go/goocanvas_3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goocanvas_3/package.nix b/pkgs/by-name/go/goocanvas_3/package.nix
index 25b6797c137d..1f0b244f2bab 100644
--- a/pkgs/by-name/go/goocanvas_3/package.nix
+++ b/pkgs/by-name/go/goocanvas_3/package.nix
@@ -61,8 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = gnome.updateScript {
-      attrPath = "${finalAttrs.pname}_${lib.versions.major finalAttrs.version}";
-      packageName = finalAttrs.pname;
+      attrPath = "goocanvas_${lib.versions.major finalAttrs.version}";
+      packageName = "goocanvas";
       versionPolicy = "odd-unstable";
     };
   };
