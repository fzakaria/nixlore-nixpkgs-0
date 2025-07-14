From: "Jonni Liljamo" <jonni@liljamo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hareThirdParty.hare-toml: 0.1.2 -> 0.2.0
Date: Mon, 14 Jul 2025 18:19:54 +0000
Message-ID: <425169.patch.c96b5b010394@nixpkgs.nixlore.dev>
In-Reply-To: <425169@nixpkgs.nixlore.dev>
References: <425169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425169/commits/c96b5b010394f65e870d649baaf25ef71163aed5
X-GitHub-Login: liljamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hare-third-party/hare-toml/default.nix          | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/hare-third-party/hare-toml/default.nix b/pkgs/development/hare-third-party/hare-toml/default.nix
index cce8f8f744ca..625de0d976d2 100644
--- a/pkgs/development/hare-third-party/hare-toml/default.nix
+++ b/pkgs/development/hare-third-party/hare-toml/default.nix
@@ -1,6 +1,5 @@
 {
   fetchFromGitea,
-  fetchpatch,
   hareHook,
   lib,
   nix-update-script,
@@ -9,24 +8,16 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "hare-toml";
-  version = "0.1.2";
+  version = "0.2.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "lunacb";
     repo = "hare-toml";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-MfflJElDMu15UBuewssqhCEsNtzmN/H421H4HV+JCWc=";
+    hash = "sha256-R0kKiIDumhpKJ/C980ncI8WL7AphEc0cRhBUGBPBm0M=";
   };
 
-  patches = [
-    # Update strconv module functions for 0.24.2
-    (fetchpatch {
-      url = "https://codeberg.org/lunacb/hare-toml/commit/9849908ba1fd3457abd6c708272ecb896954d2bc.patch";
-      hash = "sha256-herJZXJ8uusTO2b7Ddby2chIvDRuAPDFOPEt+wotTA0=";
-    })
-  ];
-
   nativeBuildInputs = [
     scdoc
     hareHook
