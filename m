From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/34] hdf5: remove gfortran from buildInputs
Date: Sun, 05 Apr 2026 00:29:18 +0000
Message-ID: <506802.patch.ffff4b6f54cc@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/ffff4b6f54cc4c52bbc9397f4904fdcf83374721
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gfortran in buildInputs was first removed in
https://github.com/NixOS/nixpkgs/pull/136571
and then added back in
https://github.com/NixOS/nixpkgs/pull/107056
for no reason.
---
 pkgs/by-name/hd/hdf5_2/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index 2f850cd9521d..eeae4a206758 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -85,8 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optional fortranSupport gfortran;
 
   buildInputs =
-    optional fortranSupport gfortran
-    ++ optionals szipSupport [
+    optionals szipSupport [
       szip
       libaec
     ]
