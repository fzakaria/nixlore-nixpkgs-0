From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libao: enable parallel building
Date: Sun, 19 Apr 2026 10:20:14 +0000
Message-ID: <511345.patch.fe55d033b95a@nixpkgs.nixlore.dev>
In-Reply-To: <511345@nixpkgs.nixlore.dev>
References: <511345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511345/commits/fe55d033b95a713223349575b32f9355d593e049
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably won't do much since it's so small.  Tested with 8 cores.
---
 pkgs/by-name/li/libao/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libao/package.nix b/pkgs/by-name/li/libao/package.nix
index ae7135d649ba..5f719fa6a9d8 100644
--- a/pkgs/by-name/li/libao/package.nix
+++ b/pkgs/by-name/li/libao/package.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  enableParallelBuilding = true;
+
   meta = {
     longDescription = ''
       Libao is Xiph.org's cross-platform audio library that allows
