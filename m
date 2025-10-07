From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnetCorePackages.dotnet_10.vmr: cherry-pick AVX-512 crash fix
Date: Tue, 07 Oct 2025 21:15:05 +0000
Message-ID: <449654.patch.f33f04dd23eb@nixpkgs.nixlore.dev>
In-Reply-To: <449654@nixpkgs.nixlore.dev>
References: <449654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449654/commits/f33f04dd23eb04bb6ee5d84c65dde293774b3254
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #431811
(cherry picked from commit ec95e68a73e1862997f5e23a6c9103378c3ebda2)
---
 pkgs/development/compilers/dotnet/vmr.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index 80c1468eb983..021eadd9d54a 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -2,6 +2,7 @@
   clangStdenv,
   lib,
   fetchurl,
+  fetchpatch,
   dotnetCorePackages,
   jq,
   curl,
@@ -144,6 +145,12 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optionals (lib.versionAtLeast version "10") [
       ./bundler-fix-file-size-estimation-when-bundling-symli.patch
+      (fetchpatch {
+        url = "https://github.com/dotnet/runtime/commit/118eacc4f40f1ef48b47c0b7ff40ac0b3ae8c28a.patch";
+        hash = "sha256-5sRGEpULAgjDjU1LKm7Pcx3Qfbr891CB9apOpYdzPyA=";
+        stripLen = 1;
+        extraPrefix = "src/runtime/";
+      })
     ];
 
   postPatch = ''
