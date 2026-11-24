From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnd: use the default rustPlatform, fix static build
Date: Tue, 24 Nov 2026 17:16:04 +0000
Message-ID: <589914.c7138937829@nixpkgs.nixlore.dev>
In-Reply-To: <589914@nixpkgs.nixlore.dev>
References: <589914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589914#issuecomment-7138937829
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build (based on master, not this PR)
```patch
diff --git a/pkgs/by-name/nn/nnd/package.nix b/pkgs/by-name/nn/nnd/package.nix
index 1968a3dc83..1fde5fb1d7 100644
--- a/pkgs/by-name/nn/nnd/package.nix
+++ b/pkgs/by-name/nn/nnd/package.nix
@@ -1,11 +1,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 {
   lib,
   fetchFromGitHub,
-  pkgsCross,
+  rustPlatform,
 }:
-let
-  inherit (pkgsCross.musl64) rustPlatform;
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nnd";
   version = "0.80";
```
I'm testing out a patch to fix the static build though since the maintainer cares about it. Jemalloc is only used on musl since the musl allocator sucks.
