From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnupatch: provide ed at runtime
Date: Fri, 20 Nov 2026 21:28:52 +0000
Message-ID: <591011.patch.03e933dd249d@nixpkgs.nixlore.dev>
In-Reply-To: <591011@nixpkgs.nixlore.dev>
References: <591011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591011/commits/03e933dd249d752103640ba41d1f0c2836fed3a6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's used at runtime for -e/--ed.
---
 pkgs/by-name/gn/gnupatch/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnupatch/package.nix b/pkgs/by-name/gn/gnupatch/package.nix
index b52a9cedee7e..391fdad8a700 100644
--- a/pkgs/by-name/gn/gnupatch/package.nix
+++ b/pkgs/by-name/gn/gnupatch/package.nix
@@ -29,12 +29,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+  configureFlags = [
+    "ED=${lib.getExe ed}"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     "ac_cv_func_strnlen_working=yes"
   ];
 
   doCheck = stdenv.hostPlatform.libc != "musl";
-  nativeCheckInputs = [ ed ];
 
   strictDeps = true;
 
