From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] global: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:08:35 +0000
Message-ID: <600690.patch.ebb61e3a4ffd@nixpkgs.nixlore.dev>
In-Reply-To: <600690@nixpkgs.nixlore.dev>
References: <600690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600690/commits/ebb61e3a4ffd0e3a041abbbc3d06118e8085dd76
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/global/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gl/global/package.nix b/pkgs/by-name/gl/global/package.nix
index 447c653a1ea8..3018e3aef170 100644
--- a/pkgs/by-name/gl/global/package.nix
+++ b/pkgs/by-name/gl/global/package.nix
@@ -5,6 +5,7 @@
   stdenv,
   libtool,
   makeWrapper,
+  bashNonInteractive,
   coreutils,
   ctags,
   ncurses,
@@ -34,12 +35,16 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     libtool
     makeWrapper
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of globash, htags-server and the gtags scripts
     ncurses
     sqlite
   ];
