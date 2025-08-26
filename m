From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transito: mark broken on darwin
Date: Tue, 26 Aug 2025 18:45:25 +0000
Message-ID: <437220.patch.b0d19e69a8ac@nixpkgs.nixlore.dev>
In-Reply-To: <437220@nixpkgs.nixlore.dev>
References: <437220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437220/commits/b0d19e69a8ac9356cf8107927d799cacf0c7c12c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/trunk/transito.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/transito.x86_64-darwin
---
 pkgs/by-name/tr/transito/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tr/transito/package.nix b/pkgs/by-name/tr/transito/package.nix
index a87a00f33753..92fb72986ac8 100644
--- a/pkgs/by-name/tr/transito/package.nix
+++ b/pkgs/by-name/tr/transito/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromSourcehut,
   pkg-config,
@@ -70,5 +71,6 @@ buildGoModule rec {
     maintainers = [ maintainers.McSinyx ];
     mainProgram = "transito";
     platforms = platforms.unix;
+    broken = stdenv.isDarwin;
   };
 }
