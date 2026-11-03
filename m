From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] cosmic-files: use system zstd
Date: Tue, 03 Nov 2026 01:08:19 +0000
Message-ID: <582500.patch.0835cc74c0ab@nixpkgs.nixlore.dev>
In-Reply-To: <582500@nixpkgs.nixlore.dev>
References: <582500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582500/commits/0835cc74c0ab265c207532fd4b63bce95fae0a54
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries, including zstd. this fixes
the build on current staging-next.

https://hydra.nixos.org/build/351789622
---
 pkgs/by-name/co/cosmic-files/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
index 24ae38e10c8e..9e656e93dd03 100644
--- a/pkgs/by-name/co/cosmic-files/package.nix
+++ b/pkgs/by-name/co/cosmic-files/package.nix
@@ -6,6 +6,7 @@
   just,
   libcosmicAppHook,
   glib,
+  zstd,
   nix-update-script,
   nixosTests,
 }:
@@ -35,7 +36,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.bindgenHook
   ];
 
-  buildInputs = [ glib ];
+  buildInputs = [
+    glib
+    zstd
+  ];
 
   dontUseJustBuild = true;
   dontUseJustCheck = true;
