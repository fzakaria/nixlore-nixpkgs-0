From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] cosmic-store: use system aws-lc and zstd
Date: Tue, 03 Nov 2026 01:08:21 +0000
Message-ID: <582500.patch.1f8940cb5d73@nixpkgs.nixlore.dev>
In-Reply-To: <582500@nixpkgs.nixlore.dev>
References: <582500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582500/commits/1f8940cb5d73f3d984045a154a5ea56723a5a8da
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries, including aws-lc and zstd.
this fixes the build on current staging-next.

https://hydra.nixos.org/build/351789654
---
 pkgs/by-name/co/cosmic-store/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-store/package.nix b/pkgs/by-name/co/cosmic-store/package.nix
index 59d50c4393d0..9e692f06e384 100644
--- a/pkgs/by-name/co/cosmic-store/package.nix
+++ b/pkgs/by-name/co/cosmic-store/package.nix
@@ -6,9 +6,11 @@
   libcosmicAppHook,
   pkg-config,
   just,
+  aws-lc,
   glib,
   flatpak,
   openssl,
+  zstd,
   nix-update-script,
   nixosTests,
 }:
@@ -39,9 +41,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     glib
     flatpak
     openssl
+    zstd
   ];
 
   dontUseJustBuild = true;
