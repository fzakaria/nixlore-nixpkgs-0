From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sassc: enable structuredAttrs, use tag/hash
Date: Mon, 16 Nov 2026 13:33:30 +0000
Message-ID: <589017.patch.8e16bcaa21a7@nixpkgs.nixlore.dev>
In-Reply-To: <589017@nixpkgs.nixlore.dev>
References: <589017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589017/commits/8e16bcaa21a727105a375f94c0033e3f68b5168e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sassc/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sassc/package.nix b/pkgs/by-name/sa/sassc/package.nix
index 90a6d97df6da..598a68d188fc 100644
--- a/pkgs/by-name/sa/sassc/package.nix
+++ b/pkgs/by-name/sa/sassc/package.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "sass";
     repo = "sassc";
-    rev = finalAttrs.version;
-    sha256 = "sha256-jcs3+orRqKt9C3c2FTdeaj4H2rBP74lW3HF8CHSm7lQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-jcs3+orRqKt9C3c2FTdeaj4H2rBP74lW3HF8CHSm7lQ=";
   };
 
   postPatch = ''
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Front-end for libsass";
     homepage = "https://github.com/sass/sassc/";
