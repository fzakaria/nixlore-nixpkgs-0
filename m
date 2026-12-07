From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellij-unwrapped: 0.46.0 -> 0.46.1
Date: Mon, 07 Dec 2026 16:37:16 +0000
Message-ID: <598822.patch.7ca959e5291a@nixpkgs.nixlore.dev>
In-Reply-To: <598822@nixpkgs.nixlore.dev>
References: <598822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598822/commits/7ca959e5291ad5a068c9a464885a76c2bb0187c5
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij-unwrapped/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zellij-unwrapped/package.nix b/pkgs/by-name/ze/zellij-unwrapped/package.nix
index 9b99ae92a66f..4451bb0a8960 100644
--- a/pkgs/by-name/ze/zellij-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zellij-unwrapped/package.nix
@@ -11,6 +11,7 @@
   libxi,
   libxkbcommon,
   pkg-config,
+  aws-lc,
   curl,
   libssh2,
   openssl,
@@ -25,17 +26,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zellij-unwrapped";
-  version = "0.46.0";
+  version = "0.46.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "zellij-org";
     repo = "zellij";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JpSNWC6jHahirUmnWRZKiVRonFjjIZx9j0V//6t1+iM=";
+    hash = "sha256-sLH3ox4DY6JkrQAaI8IxnA7or1458gF4nEKBuPuQPI8=";
   };
 
-  cargoHash = "sha256-i3Vh7w9YeGUkGIsbqA2UIiLtMqsSC+/ehdSDIfTckM8=";
+  cargoHash = "sha256-qkXg4Vt+x3r1zka5htPtlO28B6bh+oiKGsinCdBASFA=";
 
   # Omit vendored_curl to link against libcurl from nixpkgs.
   buildNoDefaultFeatures = true;
@@ -55,6 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     curl
     libssh2
     openssl
