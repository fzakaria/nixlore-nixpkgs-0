From: "Thomas Gebert" <thomas@gebert.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Change to the hash keyword instead of sha256. Also get rid of rec.
Date: Mon, 08 Dec 2025 06:01:14 +0000
Message-ID: <468885.patch.6ed25d64eb6a@nixpkgs.nixlore.dev>
In-Reply-To: <468885@nixpkgs.nixlore.dev>
References: <468885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468885/commits/6ed25d64eb6aca469fa1d548da384320311d7b49
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commandbox/package.nix | 39 +++++++++-----------------
 1 file changed, 14 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/co/commandbox/package.nix b/pkgs/by-name/co/commandbox/package.nix
index 9f146a6e2c45..c32e337ee308 100644
--- a/pkgs/by-name/co/commandbox/package.nix
+++ b/pkgs/by-name/co/commandbox/package.nix
@@ -1,21 +1,17 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchzip,
-  makeWrapper,
-  jdk11_headless,
+{ lib
+, stdenvNoCC
+, fetchzip
+, makeWrapper
+, jdk11_headless
 }:
 
-let
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname   = "commandbox";
   version = "6.2.1";
-in
-stdenvNoCC.mkDerivation rec {
-  pname = "commandbox";
-  inherit version;
 
   src = fetchzip {
-    url = "https://downloads.ortussolutions.com/ortussolutions/commandbox/${version}/commandbox-bin-${version}.zip";
-    sha256 = "sha256-2+KvhdKhP2u1YqLN28AA2n4cdPQp4wgaOrpgqS7JFp8=";
+    url = "https://downloads.ortussolutions.com/ortussolutions/commandbox/${finalAttrs.version}/commandbox-bin-${finalAttrs.version}.zip";
+    hash = "sha256-2+KvhdKhP2u1YqLN28AA2n4cdPQp4wgaOrpgqS7JFp8=";
     stripRoot = false;
   };
 
@@ -28,22 +24,15 @@ stdenvNoCC.mkDerivation rec {
 
     install -Dm755 box $out/bin/box
 
-    # Ensure a JRE is in PATH; CommandBox requires Java 8+,
-    # and docs recommend Java 11 with preliminary support for 17+. :contentReference[oaicite:2]{index=2}
-    wrapProgram $out/bin/box \
-      --prefix PATH : ${jdk11_headless}/bin
-
     runHook postInstall
   '';
 
   meta = with lib; {
     description = "CommandBox CFML CLI, package manager, and embedded CFML server";
-    homepage = "https://www.ortussolutions.com/products/commandbox";
-    license = licenses.asl20;
-    platforms = platforms.linux;
+    homepage    = "https://www.ortussolutions.com/products/commandbox";
+    license     = licenses.asl20;
+    platforms   = platforms.linux;
     mainProgram = "box";
-    maintainers = with lib.maintainers; [
-      tombert
-    ];
+    maintainers = [ ];
   };
-}
+})
