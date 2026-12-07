From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/38] tigervnc: fix for nettle_4
Date: Mon, 07 Dec 2026 22:58:17 +0000
Message-ID: <598990.patch.2fccdb880d81@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/2fccdb880d81d4599a5384d340d938879d711db9
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207225817.cotSbaq34fnd3g0yqPvYm5U05EamHJpjLGrqaGblhlI@z>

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
