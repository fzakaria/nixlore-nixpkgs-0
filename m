From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openmpi: join osh & shmem binaries in fileNamesToIterate
Date: Sat, 26 Jul 2025 20:14:42 +0000
Message-ID: <428688.patch.636fbad696dc@nixpkgs.nixlore.dev>
In-Reply-To: <428688@nixpkgs.nixlore.dev>
References: <428688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428688/commits/636fbad696dccbfd0fc32c36ff29f21e3951291d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fixup to https://github.com/NixOS/nixpkgs/pull/427890

Co-Authored-By: qbisi <qbisicwate@gmail.com>
---
 pkgs/by-name/op/openmpi/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
index bf102c526991..e137d9654099 100644
--- a/pkgs/by-name/op/openmpi/package.nix
+++ b/pkgs/by-name/op/openmpi/package.nix
@@ -157,8 +157,6 @@ stdenv.mkDerivation (finalAttrs: {
         ]
         ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform ucx) [
           "shmem"
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isLinux [
           "osh"
         ];
         s = [
