From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/34] hdf5-threadsafe: build hl by default
Date: Sun, 05 Apr 2026 00:29:21 +0000
Message-ID: <506802.patch.d8bc9fd1868f@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/d8bc9fd1868fbc2c5aa15ce113b56baacbf3a125
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disable hl first added 2017 in https://github.com/NixOS/nixpkgs/pull/30682
no longer a problem.
---
 pkgs/by-name/hd/hdf5_2/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index 15fb52a9c693..9aeaa61dae6f 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -103,7 +103,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional javaSupport "-DHDF5_BUILD_JAVA=ON"
   ++ lib.optionals threadsafe [
     "-DHDF5_ENABLE_THREADSAFE:BOOL=ON"
-    "-DHDF5_BUILD_HL_LIB=OFF"
   ];
 
   postInstall = ''
