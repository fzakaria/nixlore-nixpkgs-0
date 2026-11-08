From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avro-c: 1.12.1 -> 1.12.2
Date: Sun, 08 Nov 2026 03:31:27 +0000
Message-ID: <584818.patch.eb3cb9b96984@nixpkgs.nixlore.dev>
In-Reply-To: <584818@nixpkgs.nixlore.dev>
References: <584818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584818/commits/eb3cb9b9698494301819e1597899ba97948188ef
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avro-c/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/av/avro-c/package.nix b/pkgs/by-name/av/avro-c/package.nix
index 648247a2146a..d007c19cbe06 100644
--- a/pkgs/by-name/av/avro-c/package.nix
+++ b/pkgs/by-name/av/avro-c/package.nix
@@ -12,13 +12,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "avro-c";
-  version = "1.12.1";
+  version = "1.12.2";
 
   src = fetchurl {
-    url = "mirror://apache/avro/avro-${finalAttrs.version}/c/avro-c-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-tk4xuUcZSZVJYiqpLx2W0XQpZ87SYaCTG2O+O76Qfyw=";
+    url = "mirror://apache/avro/avro-${finalAttrs.version}/avro-src-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-RJcixELslRTY5pM/nHzPLgVEy3XJUcJbgE6h2Oc9Ers=";
   };
 
+  sourceRoot = "avro-src-${finalAttrs.version}/lang/c";
+
   postPatch = ''
     patchShebangs .
   '';
@@ -39,7 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "C library which implements parts of the Avro Specification";
     homepage = "https://avro.apache.org/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ lblasc ];
+    maintainers = with lib.maintainers; [
+      lblasc
+      smancill
+    ];
     platforms = lib.platforms.all;
   };
 })
