From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tyrolienne: add aws-lc to build inputs
Date: Sat, 07 Nov 2026 21:43:40 +0000
Message-ID: <584706.patch.98bb9256ef37@nixpkgs.nixlore.dev>
In-Reply-To: <584706@nixpkgs.nixlore.dev>
References: <584706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584706/commits/98bb9256ef373207b1aac89c70716ad2de676dca
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/pull/537108
---
 pkgs/by-name/ty/tyrolienne/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/tyrolienne/package.nix b/pkgs/by-name/ty/tyrolienne/package.nix
index 51833820ca66..6aebf4e9141d 100644
--- a/pkgs/by-name/ty/tyrolienne/package.nix
+++ b/pkgs/by-name/ty/tyrolienne/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   rustPlatform,
+  aws-lc,
   cargo-bundle,
   copyDesktopItems,
   fetchFromGitea,
@@ -39,7 +40,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cargo-bundle
   ];
 
-  buildInputs = [ libadwaita ];
+  buildInputs = [
+    aws-lc
+    libadwaita
+  ];
 
   # Tests are disabled because there are none, avoids having to recompile everything twice
   doCheck = false;
