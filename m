From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clipper2: add passthru.updateScript
Date: Sun, 14 Sep 2025 14:56:58 +0000
Message-ID: <442922.patch.5930fa7e644f@nixpkgs.nixlore.dev>
In-Reply-To: <442922@nixpkgs.nixlore.dev>
References: <442922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442922/commits/5930fa7e644f26f80bf6bfd7652612fc782ca0a9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully helps prevent r-ryantm from making mistakes like in 413003.
---
 pkgs/by-name/cl/clipper2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cl/clipper2/package.nix b/pkgs/by-name/cl/clipper2/package.nix
index 46c4bbfacae4..febf7b4a8a28 100644
--- a/pkgs/by-name/cl/clipper2/package.nix
+++ b/pkgs/by-name/cl/clipper2/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -28,6 +29,8 @@ stdenv.mkDerivation rec {
     "-DBUILD_SHARED_LIBS=ON"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Polygon Clipping and Offsetting - C++ Only";
     longDescription = ''
