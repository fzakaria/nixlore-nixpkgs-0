From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] fnc: fix build w/ glibc-2.44
Date: Wed, 23 Sep 2026 07:02:19 +0000
Message-ID: <566094.patch.c3ff0d031367@nixpkgs.nixlore.dev>
In-Reply-To: <566094@nixpkgs.nixlore.dev>
References: <566094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566094/commits/c3ff0d031367898743f6f7f2427c2f8f4fd43fba
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344147213
---
 pkgs/by-name/fn/fnc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fn/fnc/package.nix b/pkgs/by-name/fn/fnc/package.nix
index 2e6b2abcde37..20fcea12bbca 100644
--- a/pkgs/by-name/fn/fnc/package.nix
+++ b/pkgs/by-name/fn/fnc/package.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionals stdenv.cc.isGNU [
       # Needed with GCC 12
       "-Wno-error=maybe-uninitialized"
+      # Fix build w/ glibc-2.44
+      "-Wno-error=discarded-qualifiers"
     ]
   );
 
