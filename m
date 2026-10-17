From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivaldi: stop exporting glibc through LD_LIBRARY_PATH
Date: Sat, 17 Oct 2026 23:32:48 +0000
Message-ID: <575437.patch.3c294f0e9ba4@nixpkgs.nixlore.dev>
In-Reply-To: <575437@nixpkgs.nixlore.dev>
References: <575437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575437/commits/3c294f0e9ba40632b8d0c5b94e025a7067372354
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The library path includes stdenv.cc.libc and is inherited by programs
Vivaldi starts. On a host using another glibc, those programs can load
an incompatible libc under their own interpreter. With system glibc
2.42 and package glibc 2.44, sed and /bin/sh fail with
__pointer_chk_guard, version GLIBC_PRIVATE, during Vivaldi's codec setup.

The entry dates from the package's introduction, but Vivaldi's patched
interpreter already finds its matching libc in its own directory.
Removing the entry also removes the redundant RUNPATH entry and lets
the system commands start with their matching libc.
---
 pkgs/by-name/vi/vivaldi/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index efd018a5fe79..6fe68d6e1bda 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -102,7 +102,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     stdenv.cc.cc
-    stdenv.cc.libc
     zlib
     libx11
     libxt
