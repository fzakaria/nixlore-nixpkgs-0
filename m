From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] faad2: enable structuredAttrs, modernize
Date: Wed, 07 Oct 2026 14:32:59 +0000
Message-ID: <571344.patch.e2cff35137bd@nixpkgs.nixlore.dev>
In-Reply-To: <571344@nixpkgs.nixlore.dev>
References: <571344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571344/commits/e2cff35137bde2d229d2139d059a9ed287c93572
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faad2/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/faad2/package.nix b/pkgs/by-name/fa/faad2/package.nix
index 34fced08e741..e6b17601fe0a 100644
--- a/pkgs/by-name/fa/faad2/package.nix
+++ b/pkgs/by-name/fa/faad2/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "knik0";
     repo = "faad2";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-luBimrRvTMb1yo9ZXka2n2YJqmDtymR7ImbEcXqs7dE=";
   };
 
@@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     ocaml-faad = ocamlPackages.faad;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Open source MPEG-4 and MPEG-2 AAC decoder";
     homepage = "https://sourceforge.net/projects/faac/";
