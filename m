From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] cosmic-bg: drop nasm from nativeBuildInputs
Date: Thu, 03 Dec 2026 15:20:53 +0000
Message-ID: <597085.patch.a40077350096@nixpkgs.nixlore.dev>
In-Reply-To: <597085@nixpkgs.nixlore.dev>
References: <597085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597085/commits/a40077350096806339aa4f2695731a756c3f1a8c
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nasm` hasn't been a dependency for a while now.
---
 pkgs/by-name/co/cosmic-bg/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
index f868cc33ee24..8b979b78390f 100644
--- a/pkgs/by-name/co/cosmic-bg/package.nix
+++ b/pkgs/by-name/co/cosmic-bg/package.nix
@@ -6,7 +6,6 @@
   cosmic-wallpapers,
   libcosmicAppHook,
   just,
-  nasm,
   dav1d,
   nix-update-script,
   nixosTests,
@@ -38,9 +37,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     just
     libcosmicAppHook
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isx86 [
-    nasm
   ];
 
   buildInputs = [
