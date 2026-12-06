From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] netsurf-buildsystem: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:13:01 +0000
Message-ID: <598343.patch.910f0ea08377@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/910f0ea08377b2918a655e278e035784b22032fe
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netsurf-buildsystem/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ne/netsurf-buildsystem/package.nix b/pkgs/by-name/ne/netsurf-buildsystem/package.nix
index 2b83f23cea30..2d5315d8c63b 100644
--- a/pkgs/by-name/ne/netsurf-buildsystem/package.nix
+++ b/pkgs/by-name/ne/netsurf-buildsystem/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,6 +14,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-PT451WnkRnfEsXkSm95hTGV5jis+YlMWAjnR/W6uTXk=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of citools/jenkins-build.sh
+  buildInputs = [ bashNonInteractive ];
+
   makeFlags = [
     "PREFIX=$(out)"
   ];
