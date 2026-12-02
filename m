From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmap: 7.991 -> 7.993 (#594144)
Date: Wed, 02 Dec 2026 21:38:48 +0000
Message-ID: <596816.patch.0d6083e4372c@nixpkgs.nixlore.dev>
In-Reply-To: <596816@nixpkgs.nixlore.dev>
References: <596816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596816/commits/0d6083e4372cbb6d77afd8d89cd9e3c825e17722
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/nm/nmap/package.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/nm/nmap/package.nix b/pkgs/by-name/nm/nmap/package.nix
index eb517d99d818..8b076b7f8a8e 100644
--- a/pkgs/by-name/nm/nmap/package.nix
+++ b/pkgs/by-name/nm/nmap/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   pkgsStatic,
   fetchurl,
-  fetchpatch2,
   versionCheckHook,
   libpcap,
   pkg-config,
@@ -18,27 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nmap";
-  version = "7.991";
+  version = "7.993";
 
   src = fetchurl {
     url = "https://nmap.org/dist/nmap-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-pdUH8pQ3vvO+3Udx/5qqj8HCoQnduh9bHPEgJ0VpKb4=";
+    hash = "sha256-Jw5V8EkVv87LXbj+uVnUxbqGpIwJRSCk8cB1ceHHnFk=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "fix-ncat-signal-propagation.patch";
-      url = "https://github.com/nmap/nmap/commit/10fc2ebd1b99c90ec668dc34ea3d7c6faf0fa5ff.patch";
-      excludes = [ "CHANGELOG" ];
-      hash = "sha256-1hvlBCpWIws/+LvE7NN9bUPnW0QI7/4o/+YGdWIITOc=";
-    })
-    (fetchpatch2 {
-      name = "Do-not-call-NSE-if-compiling-without-Lua-support.patch";
-      url = "https://github.com/nmap/nmap/commit/4c36cf12f246b52a8d510bdde8becd5c5b3bf8b5.patch";
-      hash = "sha256-aWPHfJF1wOE5l6LQUKCqKVKxBoyNFov3r0NGEOxWpw8=";
-    })
-  ];
-
   prePatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace libz/configure \
         --replace /usr/bin/libtool ar \
