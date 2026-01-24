From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] scaleft: migrate to finalAttrs
Date: Sat, 24 Jan 2026 17:15:53 +0000
Message-ID: <483404.patch.0af47082f9aa@nixpkgs.nixlore.dev>
In-Reply-To: <483404@nixpkgs.nixlore.dev>
References: <483404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483404/commits/0af47082f9aae6953ea6c82d9c677f1608cbd181
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scaleft/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sc/scaleft/package.nix b/pkgs/by-name/sc/scaleft/package.nix
index 5f30f67148fe..57154d202733 100644
--- a/pkgs/by-name/sc/scaleft/package.nix
+++ b/pkgs/by-name/sc/scaleft/package.nix
@@ -8,12 +8,12 @@
   scaleft,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "scaleft";
   version = "1.80.1";
 
   src = fetchurl {
-    url = "https://dist.scaleft.com/repos/rpm/stable/centos/9/x86_64/1.80.1/scaleft-client-tools-${version}-1.x86_64.rpm";
+    url = "https://dist.scaleft.com/repos/rpm/stable/centos/9/x86_64/1.80.1/scaleft-client-tools-${finalAttrs.version}-1.x86_64.rpm";
     sha256 = "sha256-QrkqAgkplFF6Tp6FWKb2TJaqeOw8ec4zd9pymDP2IyY=";
   };
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
       --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
       usr/bin/sft
     patchelf \
-      --set-rpath ${libPath} \
+      --set-rpath ${finalAttrs.libPath} \
       usr/bin/sft
     ln -s $out/usr/bin/sft $out/bin/sft
     chmod +x $out/bin/sft
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   passthru.tests.version = testers.testVersion {
     package = scaleft;
     command = "sft -v";
-    version = "sft version ${version}";
+    version = "sft version ${finalAttrs.version}";
   };
 
   meta = {
@@ -57,4 +57,4 @@ stdenv.mkDerivation rec {
     platforms = [ "x86_64-linux" ];
     mainProgram = "sft";
   };
-}
+})
