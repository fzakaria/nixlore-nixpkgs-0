From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmap: fix build withLua = false
Date: Mon, 31 Aug 2026 08:08:31 +0000
Message-ID: <558289.patch.ec3c4d5c7a76@nixpkgs.nixlore.dev>
In-Reply-To: <558289@nixpkgs.nixlore.dev>
References: <558289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558289/commits/ec3c4d5c7a76be7f18e1ae571edfafa11bd130fa
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmap/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/nm/nmap/package.nix b/pkgs/by-name/nm/nmap/package.nix
index 551259efdc48..949325790597 100644
--- a/pkgs/by-name/nm/nmap/package.nix
+++ b/pkgs/by-name/nm/nmap/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   pkgsStatic,
   fetchurl,
+  fetchpatch2,
   versionCheckHook,
   libpcap,
   pkg-config,
@@ -24,6 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-pdUH8pQ3vvO+3Udx/5qqj8HCoQnduh9bHPEgJ0VpKb4=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "Do-not-call-NSE-if-compiling-without-Lua-support.patch";
+      url = "https://github.com/nmap/nmap/commit/4c36cf12f246b52a8d510bdde8becd5c5b3bf8b5.patch";
+      hash = "sha256-aWPHfJF1wOE5l6LQUKCqKVKxBoyNFov3r0NGEOxWpw8=";
+    })
+  ];
+
   prePatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace libz/configure \
         --replace /usr/bin/libtool ar \
