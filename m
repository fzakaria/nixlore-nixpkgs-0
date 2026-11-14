From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adoptopenjdk-icedtea-web: force JAVA_HOME to jdk8
Date: Sat, 14 Nov 2026 21:15:26 +0000
Message-ID: <588352.patch.3f67f0851907@nixpkgs.nixlore.dev>
In-Reply-To: <588352@nixpkgs.nixlore.dev>
References: <588352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588352/commits/3f67f085190745561b109ae60e399c38f2557be6
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix b/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix
index 001e25a8ef7c..f07203ee701a 100644
--- a/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix
+++ b/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix
@@ -13,6 +13,7 @@
   npapi_sdk,
   bash,
   bc,
+  makeWrapper,
 }:
 let
   jdk = jdk8;
@@ -33,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     pkg-config
     bc
+    makeWrapper
   ];
   buildInputs = [
     cargo
@@ -78,6 +80,9 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     mkdir -p $out/share/applications
     cp javaws.desktop itweb-settings.desktop policyeditor.desktop $out/share/applications
+    for p in javaws itweb-settings policyeditor; do
+      wrapProgram "$out/bin/$p" --set JAVA_HOME ${jdk.home}
+    done
   '';
 
   meta = {
