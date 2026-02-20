From: "Rouben Rehman" <rouben.rehman@akustik.rwth-aachen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bambu-studio: 02.04.00.70 -> 02.05.00.66
Date: Fri, 20 Feb 2026 11:05:08 +0000
Message-ID: <492433.patch.8a8629d597f6@nixpkgs.nixlore.dev>
In-Reply-To: <492433@nixpkgs.nixlore.dev>
References: <492433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492433/commits/8a8629d597f6d22e015d3766809fe1ec8fc63cfe
X-GitHub-Login: RoubenRehman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bambu-studio/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
index a245a414b1bc..3c2e0e7d37e6 100644
--- a/pkgs/by-name/ba/bambu-studio/package.nix
+++ b/pkgs/by-name/ba/bambu-studio/package.nix
@@ -57,13 +57,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bambu-studio";
-  version = "02.04.00.70";
+  version = "02.05.00.66";
 
   src = fetchFromGitHub {
     owner = "bambulab";
     repo = "BambuStudio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BrH8gKbc0y76wbWrQxU+0xMJcYAm4Gi/xmECVf6pGkI=";
+    hash = "sha256-ySX7QwylaCrPO4PrWjiNeXVI1LeJPZw3F6fSoYKB5Jw=";
   };
 
   nativeBuildInputs = [
@@ -122,13 +122,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./patches/no-cereal.patch
     # Cmake 4 support
     ./patches/cmake.patch
-    # Fix build with gcc15
-    # https://github.com/bambulab/BambuStudio/pull/8555
-    (fetchpatch {
-      name = "bambu-studio-include-stdint-header.patch";
-      url = "https://github.com/bambulab/BambuStudio/commit/434752bf643933f22348d78335abe7f60550e736.patch";
-      hash = "sha256-vWqTM6IHL/gBncLk6gZHw+dFe0sdVuPdUqYeVJUbTis=";
-    })
   ];
 
   doCheck = true;
