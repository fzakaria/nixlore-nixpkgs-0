From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kallisto: fix build
Date: Thu, 28 Aug 2025 20:15:34 +0000
Message-ID: <438016.patch.02d525b28aae@nixpkgs.nixlore.dev>
In-Reply-To: <438016@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016/commits/02d525b28aaefa669a09617d74d2c56e2b033778
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails because of temlate-body warning upgraded to error
---
 pkgs/by-name/ka/kallisto/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ka/kallisto/package.nix b/pkgs/by-name/ka/kallisto/package.nix
index 63ed552052cb..cff292a2f04c 100644
--- a/pkgs/by-name/ka/kallisto/package.nix
+++ b/pkgs/by-name/ka/kallisto/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=template-body";
+
   cmakeFlags = [ "-DUSE_HDF5=ON" ];
 
   enableParallelBuilding = false;
