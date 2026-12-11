From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] udig: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:14:42 +0000
Message-ID: <600694.patch.f8c3be8e0af5@nixpkgs.nixlore.dev>
In-Reply-To: <600694@nixpkgs.nixlore.dev>
References: <600694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600694/commits/f8c3be8e0af53dd5d966fa84d95592c9c143d558
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ud/udig/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ud/udig/package.nix b/pkgs/by-name/ud/udig/package.nix
index 275c84436937..4907e75080e0 100644
--- a/pkgs/by-name/ud/udig/package.nix
+++ b/pkgs/by-name/ud/udig/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  bashNonInteractive,
   unzip,
   makeWrapper,
   jre8,
@@ -42,11 +43,17 @@ let
       meta
       ;
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     nativeBuildInputs = [
       unzip
       makeWrapper
     ];
 
+    # Shebangs of udig.sh, udig-clean.sh and udig-debug.sh
+    buildInputs = [ bashNonInteractive ];
+
     installPhase = ''
       install -dm755 $out/bin $out/opt/udig
       cp -r . $out/opt/udig
