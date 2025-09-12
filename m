From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotosocial: pin to go 1.24
Date: Fri, 12 Sep 2025 09:19:00 +0000
Message-ID: <442312.patch.d8d434583626@nixpkgs.nixlore.dev>
In-Reply-To: <442312@nixpkgs.nixlore.dev>
References: <442312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442312/commits/d8d434583626b82bd6b8c9f0d11202b0dda2feea
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build currently broken with go 1.25
https://hydra.nixos.org/build/307095866/nixlog/1
---
 pkgs/by-name/go/gotosocial/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gotosocial/package.nix b/pkgs/by-name/go/gotosocial/package.nix
index 24d8207cf5ec..4fdc47797a80 100644
--- a/pkgs/by-name/go/gotosocial/package.nix
+++ b/pkgs/by-name/go/gotosocial/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchurl,
   fetchFromGitea,
-  buildGoModule,
+  buildGo124Module,
   nixosTests,
 }:
 let
@@ -17,7 +17,7 @@ let
     hash = "sha256-et1jguboadjJJdUpugmRvkAtpdfHxn4+ftXUH/hWTdE=";
   };
 in
-buildGoModule rec {
+buildGo124Module rec {
   inherit version;
   pname = repo;
 
