From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfig: use upstream-accepted patches for C23 compatibility
Date: Fri, 02 Jan 2026 21:40:22 +0000
Message-ID: <476379.patch.77158cb2bb58@nixpkgs.nixlore.dev>
In-Reply-To: <476379@nixpkgs.nixlore.dev>
References: <476379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476379/commits/77158cb2bb58aa6ad022c58f5d550f51ff72faf3
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfig/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/xf/xfig/package.nix b/pkgs/by-name/xf/xfig/package.nix
index f88b70103928..fd2e3ca1b263 100644
--- a/pkgs/by-name/xf/xfig/package.nix
+++ b/pkgs/by-name/xf/xfig/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   makeWrapper,
   imagemagick,
   libXpm,
@@ -38,6 +39,18 @@ stdenv.mkDerivation rec {
     libXft
   ];
 
+  # Upstream-accepted patches for C23 compatibility from Gentoo and Debian
+  patches = [
+    (fetchpatch {
+      url = "https://www-user.tu-chemnitz.de/~hamari/distfiles/xfig-3.2.9a-modern-c.patch";
+      hash = "sha256-brUonsrWP97QnIkHnAHa2PSAiV9JUVOzmu0kvuLNFGw=";
+    })
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/x/xfig/1%3A3.2.9a-4/debian/patches/19_boolean.patch";
+      hash = "sha256-cMUyp/93bCva4gT349IThhuYmOGZBd0EZ38Y4JrxZn8=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace src/main.c --replace-fail '"fig2dev"' '"${fig2dev}/bin/fig2dev"'
   '';
