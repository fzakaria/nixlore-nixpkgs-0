From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netcdf: enable szip with libaec
Date: Wed, 13 May 2026 06:10:55 +0000
Message-ID: <519654.patch.10d3dda73c18@nixpkgs.nixlore.dev>
In-Reply-To: <519654@nixpkgs.nixlore.dev>
References: <519654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519654/commits/10d3dda73c183a2c640a619d87d96bc6a1723295
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hdf5 did that in merge 4fcc02b9c which casued failure:
https://hydra.nixos.org/build/328852032/nixlog/1/tail
so I assume we simply do the same with netcdf.
---
 pkgs/by-name/ne/netcdf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netcdf/package.nix b/pkgs/by-name/ne/netcdf/package.nix
index f35fd1168b55..968866a20e5f 100644
--- a/pkgs/by-name/ne/netcdf/package.nix
+++ b/pkgs/by-name/ne/netcdf/package.nix
@@ -7,8 +7,8 @@
   bzip2,
   libzip,
   zstd,
-  szipSupport ? false,
-  szip,
+  szipSupport ? hdf5.szipSupport,
+  libaec,
   libxml2,
   m4,
   curl, # for DAP
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     libzip
     zstd
   ]
-  ++ lib.optional szipSupport szip
+  ++ lib.optional szipSupport libaec
   ++ lib.optional mpiSupport mpi;
 
   strictDeps = true;
