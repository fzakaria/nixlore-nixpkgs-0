From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] bigloo: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:41:40 +0000
Message-ID: <600708.patch.27472ddb20e2@nixpkgs.nixlore.dev>
In-Reply-To: <600708@nixpkgs.nixlore.dev>
References: <600708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600708/commits/27472ddb20e270f9efe2b6f982f294ed0bd29357
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bigloo/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bigloo/package.nix b/pkgs/by-name/bi/bigloo/package.nix
index 6e0b54cbca75..e7e4e02c0539 100644
--- a/pkgs/by-name/bi/bigloo/package.nix
+++ b/pkgs/by-name/bi/bigloo/package.nix
@@ -2,6 +2,7 @@
   fetchurl,
   lib,
   stdenv,
+  bashNonInteractive,
   autoconf,
   automake,
   libtool,
@@ -18,13 +19,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-RCXDf0meLfGnvjM0roUg/XYhRzPZ2f6XsvunHRxM9js=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoconf
     automake
     libtool
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+  buildInputs = [
+    bashNonInteractive # Shebangs of bigloo.sh and the other scripts
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libunistring
   ];
 
