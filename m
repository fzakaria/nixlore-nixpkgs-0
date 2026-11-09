From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gfold: fix build with system libgit2
Date: Mon, 09 Nov 2026 23:32:34 +0000
Message-ID: <585777.patch.d71ee5bd411d@nixpkgs.nixlore.dev>
In-Reply-To: <585777@nixpkgs.nixlore.dev>
References: <585777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585777/commits/d71ee5bd411df60b1a7cc5004008a274797930da
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gfold/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gf/gfold/package.nix b/pkgs/by-name/gf/gfold/package.nix
index a1c64902b4ed..3b5bba1b9395 100644
--- a/pkgs/by-name/gf/gfold/package.nix
+++ b/pkgs/by-name/gf/gfold/package.nix
@@ -2,9 +2,11 @@
   fetchFromGitHub,
   gfold,
   lib,
+  libgit2,
   rustPlatform,
   testers,
   mold,
+  pkg-config,
   nix-update-script,
 }:
 
@@ -21,7 +23,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-LvUr3T2XOm7mHUjDE5HgBQiHI3Sq9oW7wxAjj2IXQ80=";
 
-  nativeBuildInputs = [ mold ];
+  nativeBuildInputs = [
+    mold
+    pkg-config
+  ];
+
+  buildInputs = [ libgit2 ];
 
   passthru = {
     updateScript = nix-update-script { };
