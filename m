From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hayabusa: switched version tracking to tags
Date: Wed, 27 Aug 2025 06:53:50 +0000
Message-ID: <437419.patch.9c1b34afceac@nixpkgs.nixlore.dev>
In-Reply-To: <437419@nixpkgs.nixlore.dev>
References: <437419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437419/commits/9c1b34afceacec0cb31bd1620484d71eb23e54d2
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: langsjo <104687438+langsjo@users.noreply.github.com>
---
 pkgs/by-name/ha/hayabusa/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/hayabusa/package.nix b/pkgs/by-name/ha/hayabusa/package.nix
index f4fe76e84a9e..08c4bb54e3d1 100644
--- a/pkgs/by-name/ha/hayabusa/package.nix
+++ b/pkgs/by-name/ha/hayabusa/package.nix
@@ -7,14 +7,14 @@
   vulkan-loader,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hayabusa";
-  version = "unstable-2023-11-29";
+  version = "0.3.9";
 
   src = fetchFromGitHub {
     owner = "notarin";
     repo = "hayabusa";
-    rev = "1d6b8cfd301d60ff9f6946970b51818c036083b0";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-w9vXC7L7IP4QLPFS1IgPOKSm7fT7W0R+NsHTdAfIupg=";
   };
 
@@ -48,4 +48,4 @@ rustPlatform.buildRustPackage {
     mainProgram = "hayabusa";
     platforms = lib.platforms.linux;
   };
-}
+})
