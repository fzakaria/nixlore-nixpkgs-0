From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shadowsocks-libev: fix compilation with GCC 13
Date: Mon, 12 Oct 2026 00:03:05 +0000
Message-ID: <573017.patch.1e860404992e@nixpkgs.nixlore.dev>
In-Reply-To: <573017@nixpkgs.nixlore.dev>
References: <573017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573017/commits/1e860404992e11283ba363a645ee129901e87e2b
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport an upstream patch [1] to fix the build [2].

[1]: https://github.com/shadowsocks/shadowsocks-c/pull/3038
[2]: https://hydra.nixos.org/build/347275640
---
 pkgs/by-name/sh/shadowsocks-libev/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shadowsocks-libev/package.nix b/pkgs/by-name/sh/shadowsocks-libev/package.nix
index e5a268770b56..ba39aeda7f71 100644
--- a/pkgs/by-name/sh/shadowsocks-libev/package.nix
+++ b/pkgs/by-name/sh/shadowsocks-libev/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
+  fetchpatch2,
   cmake,
   libsodium,
   mbedtls,
@@ -34,6 +34,14 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    # Fix compilation with GCC 13.
+    (fetchpatch2 {
+      url = "https://github.com/shadowsocks/shadowsocks-c/commit/59a6aca7597c46cd1d079631d3061d952fbd0d6e.patch?full_index=1";
+      hash = "sha256-YWivyN9s1L7tZ8Fui7FprDQPOiX6j+1aG1D7UcLs4mA=";
+    })
+  ];
+
   buildInputs = [
     libsodium
     mbedtls
