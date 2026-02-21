From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/52] barcode: use finalAttrs, update fetch args, fully qualify lib attrs in meta
Date: Sat, 21 Feb 2026 14:28:12 +0000
Message-ID: <492790.patch.8e66dc69206d@nixpkgs.nixlore.dev>
In-Reply-To: <492790@nixpkgs.nixlore.dev>
References: <492790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492790/commits/8e66dc69206da44436e9cd3c04af81fd47946125
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to finalAttrs form, replace pname/version interpolation with finalAttrs.version,
update to hash attr, and replace broad `with lib;` with explicit lib-qualified attributes.
---
 pkgs/by-name/ba/barcode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/barcode/package.nix b/pkgs/by-name/ba/barcode/package.nix
index f58b710140df..fcd810276487 100644
--- a/pkgs/by-name/ba/barcode/package.nix
+++ b/pkgs/by-name/ba/barcode/package.nix
@@ -10,14 +10,14 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "barcode";
   src = fetchurl {
     url = "mirror://gnu/barcode/barcode-${finalAttrs.version}.tar.xz";
-    sha256 = "1indapql5fjz0bysyc88cmc54y8phqrbi7c76p71fgjp45jcyzp8";
+    hash = "sha256-6H7PZCFXPhfONYeduDKGF3lSWGUIMa/9Al+6QvFVzcY=";
   };
   patches = [
     # Pull upstream patch for -fno-common toolchains.
     (fetchpatch {
       name = "fno-common.patch";
       url = "http://git.savannah.gnu.org/cgit/barcode.git/patch/?id=4654f68706a459c9602d9932b56a56e8930f7d53";
-      sha256 = "15kclzcwlh0ymr7m48vc0m8z98q0wf4xbfcky4g1y8yvvpvvrfgc";
+      hash = "sha256-7Lm8993bIx8e8ZO51YnjAKP0UQVsI1JPrh5AytmnbJY=";
     })
   ];
 
