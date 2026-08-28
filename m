From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/82] vg: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:28 +0000
Message-ID: <557451.patch.315030e07698@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/315030e076982e8dbd72db7ad8cd52d193c615ea
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344214471
---
 pkgs/by-name/vg/vg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vg/vg/package.nix b/pkgs/by-name/vg/vg/package.nix
index b0c38d6c3cd5..5cc0fb425efb 100644
--- a/pkgs/by-name/vg/vg/package.nix
+++ b/pkgs/by-name/vg/vg/package.nix
@@ -133,6 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_CFLAGS_COMPILE = toString [
       "-Wno-error=stringop-overflow"
       "-Wno-error=unterminated-string-initialization"
+      "-Wno-error=discarded-qualifiers"
     ];
   };
 
