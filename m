From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fdk_aac: enable structuredAttrs, use hash
Date: Mon, 26 Oct 2026 22:44:14 +0000
Message-ID: <579424.patch.a221b27123b2@nixpkgs.nixlore.dev>
In-Reply-To: <579424@nixpkgs.nixlore.dev>
References: <579424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579424/commits/a221b27123b2d41fb6cdd9e4052b950b86bf4ad9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdk_aac/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fd/fdk_aac/package.nix b/pkgs/by-name/fd/fdk_aac/package.nix
index 525264218065..3b4f956199e4 100644
--- a/pkgs/by-name/fd/fdk_aac/package.nix
+++ b/pkgs/by-name/fd/fdk_aac/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://sourceforge/opencore-amr/fdk-aac/fdk-aac-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-gptrie7zgkCc2mhX/YKvhPq7Y0F7CO3p6npVP4Ect54=";
+    hash = "sha256-gptrie7zgkCc2mhX/YKvhPq7Y0F7CO3p6npVP4Ect54=";
   };
 
   outputs = [
@@ -25,6 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = lib.optional exampleSupport "--enable-example";
 
+  __structuredAttrs = true;
+
   meta = {
     description = "High-quality implementation of the AAC codec from Android";
     homepage = "https://sourceforge.net/projects/opencore-amr/";
