From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secp256k1-jdk: add nix-update-script
Date: Sun, 02 Aug 2026 16:01:12 +0000
Message-ID: <548466.patch.f06bc88ebb8e@nixpkgs.nixlore.dev>
In-Reply-To: <548466@nixpkgs.nixlore.dev>
References: <548466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548466/commits/f06bc88ebb8ed29aee58f0d45987e88adb61734c
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add nix-update-script.

Also change `rev` to `tag` in `fetchFromGitHub`.
---
 pkgs/by-name/se/secp256k1-jdk/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/secp256k1-jdk/package.nix b/pkgs/by-name/se/secp256k1-jdk/package.nix
index 1acb5d832481..13324af60281 100644
--- a/pkgs/by-name/se/secp256k1-jdk/package.nix
+++ b/pkgs/by-name/se/secp256k1-jdk/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   maven,
   jdk25,
+  nix-update-script,
 }:
 
 maven.buildMavenPackage (finalAttrs: {
@@ -12,7 +13,7 @@ maven.buildMavenPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "bitcoinj";
     repo = "secp256k1-jdk";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-F2e4NDPEU7ZAu4+fvEd4BRbE2JwCvUiMeXHTMDXbIJE=";
   };
 
@@ -44,6 +45,8 @@ maven.buildMavenPackage (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/bitcoinj/secp256k1-jdk/blob/master/CHANGELOG.adoc";
     description = "Java library providing Elliptic Curve Cryptography on curve secp256k1";
