From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/51] tigervnc: fix for nettle_4
Date: Mon, 07 Dec 2026 22:58:30 +0000
Message-ID: <598990.patch.1d5a59691bb1@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/1d5a59691bb1b73dbe6297a6ac0f42ea6ed359e7
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tigervnc/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index 168a4a152477..7c0581d1898f 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   xorg-server,
   util-macros,
   tab-window-manager,
@@ -34,7 +35,7 @@
   gnutls,
   gawk,
   pam,
-  nettle,
+  nettle_4,
   xterm,
   openssh,
   perl,
@@ -62,6 +63,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-yyJCtv48gKftyYND0v18qvh4gimxJt22vxiZBSNZ07U=";
   };
 
+  patches = [
+    (fetchpatch {
+      # https://github.com/TigerVNC/tigervnc/pull/2093
+      # nettle_4 compatibility
+      # github patch does not cleanly apply, but we can use the rebased version from fedora instead
+      url = "https://src.fedoraproject.org/rpms/tigervnc/raw/10d2f56c809d1392cd0ea92c3e9118c89b2b2dab/f/tigervnc-nettle4.patch";
+      hash = "sha256-D0vJkV+2sisx6m5/uaQ3+V+co+Yxre1baQrDnjPzzrI=";
+    })
+  ];
+
   postPatch =
     lib.optionalString stdenv.hostPlatform.isLinux ''
       sed -i -e '/^\$cmd \.= " -pn";/a$cmd .= " -xkbdir ${xkeyboard_config}/etc/X11/xkb";' unix/vncserver/vncserver.in
@@ -164,7 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux (
     [
-      nettle
+      nettle_4
       pam
       perl
       xorgproto
