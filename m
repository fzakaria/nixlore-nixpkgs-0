From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] lxtask: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:35:37 +0000
Message-ID: <600704.patch.087015aef7d0@nixpkgs.nixlore.dev>
In-Reply-To: <600704@nixpkgs.nixlore.dev>
References: <600704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600704/commits/087015aef7d0dcb3cb21da840ba401a9306bcdab
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxtask/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/lx/lxtask/package.nix b/pkgs/by-name/lx/lxtask/package.nix
index 4f83726c5b43..788eac336dd8 100644
--- a/pkgs/by-name/lx/lxtask/package.nix
+++ b/pkgs/by-name/lx/lxtask/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  glib,
   gtk3,
   intltool,
   libintl,
@@ -21,8 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-BI50jV/17jGX91rcmg98+gkoy35oNpdSSaVDLyagbIc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
+    glib # AM_GLIB_GNU_GETTEXT
     intltool
     pkg-config
   ];
