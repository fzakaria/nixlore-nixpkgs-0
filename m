From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gource: 0.55 -> 0.56
Date: Wed, 18 Mar 2026 09:58:15 +0000
Message-ID: <500980.patch.7081de57d8ff@nixpkgs.nixlore.dev>
In-Reply-To: <500980@nixpkgs.nixlore.dev>
References: <500980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500980/commits/7081de57d8ff197336e5b23bcf114ec6996d7a9b
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gource/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/go/gource/package.nix b/pkgs/by-name/go/gource/package.nix
index 55e9b4704602..66ab89b8889d 100644
--- a/pkgs/by-name/go/gource/package.nix
+++ b/pkgs/by-name/go/gource/package.nix
@@ -22,21 +22,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gource";
-  version = "0.55";
+  version = "0.56";
 
   src = fetchurl {
     url = "https://github.com/acaudwell/Gource/releases/download/gource-${finalAttrs.version}/gource-${finalAttrs.version}.tar.gz";
-    hash = "sha256-yCOSEtKLB1CNnkd2GZdoAmgWKPwl6z4E9mcRdwE8AUI=";
+    hash = "sha256-My2Jual5sXQX+84O3XKxmRTxQJ/RJqE9EXh9DhXcDXk=";
   };
 
   postPatch = ''
     # remove bundled library
     rm -r src/tinyxml
-
-    # Fix build with boost 1.89
-    rm m4/ax_boost_system.m4
-    substituteInPlace configure.ac \
-      --replace-fail "AX_BOOST_SYSTEM" ""
   '';
 
   nativeBuildInputs = [
