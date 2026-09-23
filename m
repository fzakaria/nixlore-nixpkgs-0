From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] liquidwar: fix build w/ glibc-2.44
Date: Wed, 23 Sep 2026 07:02:21 +0000
Message-ID: <566094.patch.6e4c64d6deb0@nixpkgs.nixlore.dev>
In-Reply-To: <566094@nixpkgs.nixlore.dev>
References: <566094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566094/commits/6e4c64d6deb09965e0c6994b605095222494467f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344166064
---
 pkgs/by-name/li/liquidwar/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/liquidwar/package.nix b/pkgs/by-name/li/liquidwar/package.nix
index 8da0022a3421..35761a6e8d8d 100644
--- a/pkgs/by-name/li/liquidwar/package.nix
+++ b/pkgs/by-name/li/liquidwar/package.nix
@@ -96,6 +96,8 @@ stdenv.mkDerivation (finalAttrs: {
       "-Wno-error=address"
       "-Wno-error=use-after-free"
       "-std=gnu17"
+      # Fix build w/ glibc-2.44
+      "-Wno-error=discarded-qualifiers"
     ]
     ++ [
       "-Wno-error=deprecated-declarations"
