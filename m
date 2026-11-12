From: "Kyle Sferrazza" <git@kylesferrazza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvncserver: backport dynamic resize fixes
Date: Thu, 12 Nov 2026 04:51:56 +0000
Message-ID: <587023.patch.a8b4a74b2695@nixpkgs.nixlore.dev>
In-Reply-To: <587023@nixpkgs.nixlore.dev>
References: <587023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587023/commits/a8b4a74b2695a9f42ef1a8cdcfe9bacf83c06637
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvncserver/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/li/libvncserver/package.nix b/pkgs/by-name/li/libvncserver/package.nix
index 793d418dd629..077efe82adaf 100644
--- a/pkgs/by-name/li/libvncserver/package.nix
+++ b/pkgs/by-name/li/libvncserver/package.nix
@@ -52,6 +52,18 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/LibVNC/libvncserver/commit/009008e2f4d5a54dd71f422070df3af7b3dbc931.patch";
       hash = "sha256-ZgpiIS7KoRzDmVLQ0J86wTFFykCBVMt6bZwJsFvIO74=";
     })
+
+    # libvncclient: dynamic resolution resizing support for wayvnc
+    (fetchpatch {
+      name = "libvncclient-maintain-screen-data-extdesktopsize.patch";
+      url = "https://github.com/LibVNC/libvncserver/commit/8ea6ed0629cc9aeee2f1447c029cc7cc5be5602d.patch";
+      hash = "sha256-Fa23Xon5IPn0o3rTgbJe/3ObkKETyLJvws9fUvLVPCA=";
+    })
+    (fetchpatch {
+      name = "libvncclient-allow-screen-id-0.patch";
+      url = "https://github.com/LibVNC/libvncserver/commit/041ea576c3dddd6c7169935aaf8889673024fbfc.patch";
+      hash = "sha256-XWEhoGBYdW4k4mUK95iSWuCSgEaBcn4rgacMnEUHpj8=";
+    })
   ];
 
   nativeBuildInputs = [
