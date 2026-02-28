From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] curl-impersonate: fix on darwin
Date: Sat, 28 Feb 2026 18:59:30 +0000
Message-ID: <495277.patch.30afa83ef1d4@nixpkgs.nixlore.dev>
In-Reply-To: <495277@nixpkgs.nixlore.dev>
References: <495277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495277/commits/30afa83ef1d49ddb56107fb52ecbbd6980468436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a2ce28aa7f311d3befe30c27b3dae6a367b9cf7b)
---
 pkgs/by-name/cu/curl-impersonate/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cu/curl-impersonate/package.nix b/pkgs/by-name/cu/curl-impersonate/package.nix
index f7b6ea5718ed..ee93a60d52f4 100644
--- a/pkgs/by-name/cu/curl-impersonate/package.nix
+++ b/pkgs/by-name/cu/curl-impersonate/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  darwin,
   fetchFromGitHub,
   callPackage,
   buildGoModule,
@@ -74,6 +75,9 @@ stdenv.mkDerivation rec {
     zlib
     zstd
     sqlite
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.ICU
   ];
 
   configureFlags = [
