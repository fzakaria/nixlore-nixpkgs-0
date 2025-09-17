From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] lmdb: windows -> windowsPackages
Date: Wed, 17 Sep 2025 21:40:33 +0000
Message-ID: <443874.patch.a1b437482645@nixpkgs.nixlore.dev>
In-Reply-To: <443874@nixpkgs.nixlore.dev>
References: <443874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443874/commits/a1b4374826453ce5a3392b271bc7236a0729c98d
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lm/lmdb/package.nix b/pkgs/by-name/lm/lmdb/package.nix
index a1c592565271..15992629f683 100644
--- a/pkgs/by-name/lm/lmdb/package.nix
+++ b/pkgs/by-name/lm/lmdb/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  windows,
+  windowsPackages,
 }:
 
 stdenv.mkDerivation rec {
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     "dev"
   ];
 
-  buildInputs = lib.optional stdenv.hostPlatform.isWindows windows.pthreads;
+  buildInputs = lib.optional stdenv.hostPlatform.isWindows windowsPackages.pthreads;
 
   makeFlags = [
     "prefix=$(out)"
