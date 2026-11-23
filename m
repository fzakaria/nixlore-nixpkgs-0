From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dlx: enable strictDeps, enable structuredAttrs
Date: Mon, 23 Nov 2026 15:38:04 +0000
Message-ID: <592160.patch.8000778f3eef@nixpkgs.nixlore.dev>
In-Reply-To: <592160@nixpkgs.nixlore.dev>
References: <592160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592160/commits/8000778f3eef5ef3d28428f2d2ff00b1aab433a6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dlx/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/dl/dlx/package.nix b/pkgs/by-name/dl/dlx/package.nix
index 5afed01df063..290018f278b2 100644
--- a/pkgs/by-name/dl/dlx/package.nix
+++ b/pkgs/by-name/dl/dlx/package.nix
@@ -13,13 +13,13 @@ stdenv.mkDerivation {
     hash = "sha256-r4FlMbfsGH50V502EfqzRwAqVv4vpdyH3zFlZW2kCBQ=";
   };
 
-  preBuild = ''
-    makeFlagsArray+=(
-      CC="${stdenv.cc.targetPrefix}cc"
-      LINK="${stdenv.cc.targetPrefix}cc"
-      CFLAGS="-O2 -Wno-implicit-function-declaration"
-    )
-  '';
+  strictDeps = true;
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "LINK=${stdenv.cc.targetPrefix}cc"
+    "CFLAGS=-O2 -Wno-implicit-function-declaration"
+  ];
 
   hardeningDisable = [ "format" ];
 
@@ -31,6 +31,8 @@ stdenv.mkDerivation {
     mv README.txt MANUAL.TXT $out/share/dlx/doc/
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.davidviner.com/dlx.html?name=DLX+Simulator";
     description = "DLX simulator written in C";
