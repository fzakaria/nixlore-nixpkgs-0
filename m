From: "Saterfield990" <traysaterfield@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcmanfm: fix build failure
Date: Wed, 16 Jul 2025 13:11:31 +0000
Message-ID: <425784.patch.f15bfaa859af@nixpkgs.nixlore.dev>
In-Reply-To: <425784@nixpkgs.nixlore.dev>
References: <425784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425784/commits/f15bfaa859afc3a780df431782798df5f2c65f88
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcmanfm/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pc/pcmanfm/package.nix b/pkgs/by-name/pc/pcmanfm/package.nix
index 3f5e3b0d84b2..236c76334299 100644
--- a/pkgs/by-name/pc/pcmanfm/package.nix
+++ b/pkgs/by-name/pc/pcmanfm/package.nix
@@ -14,6 +14,8 @@
   withGtk3 ? true,
   gtk2,
   gtk3,
+  gettext,
+  nix-update-script,
 }:
 
 let
@@ -48,8 +50,12 @@ stdenv.mkDerivation (finalAttrs: {
     adwaita-icon-theme
   ];
 
+  env.ACLOCAL = "aclocal -I ${gettext}/share/gettext/m4";
+
   configureFlags = optional withGtk3 "--with-gtk=3";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://blog.lxde.org/category/pcmanfm/";
     license = lib.licenses.gpl2Plus;
