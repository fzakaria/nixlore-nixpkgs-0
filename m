From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-release: 1.1.3 -> 1.1.5
Date: Mon, 24 Aug 2026 01:52:51 +0000
Message-ID: <555920.patch.8530561db835@nixpkgs.nixlore.dev>
In-Reply-To: <555920@nixpkgs.nixlore.dev>
References: <555920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555920/commits/8530561db835ad0f2c6baeb584881305b70e71fb
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `checkFlags` to skip tests that require an internet connection
---
 pkgs/by-name/ca/cargo-release/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-release/package.nix b/pkgs/by-name/ca/cargo-release/package.nix
index 5f9f688ce43b..3cdda7c8723e 100644
--- a/pkgs/by-name/ca/cargo-release/package.nix
+++ b/pkgs/by-name/ca/cargo-release/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-release";
-  version = "1.1.3";
+  version = "1.1.5";
 
   src = fetchFromGitHub {
     owner = "crate-ci";
     repo = "cargo-release";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5fe+iIPZAKi8aQW2PfanO7U2d70Oc3KvL/RZTV9/ZU8=";
+    hash = "sha256-ukzR9VAbrvI+r01D7vCXeBouQeamCtEnKmBg8kKGRpg=";
   };
 
-  cargoHash = "sha256-abTQuKpVcjorr6RQ1t9sAzqvS39XT6lg4fALAqO68YI=";
+  cargoHash = "sha256-E+ZhFMfASA6rP4E/+hbZihe0Rzf7RRe3I+W+wj389bo=";
 
   nativeBuildInputs = [
     pkg-config
@@ -40,6 +40,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     git
   ];
 
+  checkFlags = [
+    # Skip tests that require internet connection
+    "--skip=publish::unpublished_git_dependency"
+    "--skip=publish::unpublished_workspace_dependency"
+  ];
+
   # disable vendored-libgit2 and vendored-openssl
   buildNoDefaultFeatures = true;
 
