From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: 13.2.1 -> 14.5.0
Date: Sat, 12 Sep 2026 13:13:00 +0000
Message-ID: <524641.c5646104832@nixpkgs.nixlore.dev>
In-Reply-To: <524641@nixpkgs.nixlore.dev>
References: <524641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524641#issuecomment-5646104832
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I can test later if any extra changes are required although I don't believe this would be relevant for the nixpkgs package. Based on my understanding of the default stdenv, Harfbuzz is built with GCC.
> 
> Darwin uses llvm/clang by default. I can confirm this bump fixes `-A harfbuzz` build with llvm 23 on my aarch64-darwin as I tested with `git cherry-pick`

So just to clarify, this PR fixes the build issues with llvm 23 already? I'm not quite sure if your message implies that this bump fixes the build with llvm 23 or if the patches from the upstream dicussion are required to fix it.

I can build the harfbuzz version from this PR with `llvmPackages_23.clang` (`llvmPackages_23.stdenv.cc` is clang 23.1.0-rc1 for x86_64-linux) from the staging commit this is based when using:

```patch
diff --git i/pkgs/by-name/ha/harfbuzz/package.nix w/pkgs/by-name/ha/harfbuzz/package.nix
index c6d539f7517b..a57d87399e52 100644
--- i/pkgs/by-name/ha/harfbuzz/package.nix
+++ w/pkgs/by-name/ha/harfbuzz/package.nix
@@ -35,9 +35,10 @@
   mapnik,
   qt5,
   testers,
+  llvmPackages_23,
 }:

-stdenv.mkDerivation (finalAttrs: {
+llvmPackages_23.stdenv.mkDerivation (finalAttrs: {
   pname = "harfbuzz${lib.optionalString withIcu "-icu"}";
   version = "14.4.0";
```
