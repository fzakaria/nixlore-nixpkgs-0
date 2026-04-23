From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-25.11] Revert "zellij: 0.43.1 -> 0.44.1"
Date: Thu, 23 Apr 2026 06:44:49 +0000
Message-ID: <512626.c4302258637@nixpkgs.nixlore.dev>
In-Reply-To: <512626@nixpkgs.nixlore.dev>
References: <512626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512626#issuecomment-4302258637
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You may be able to use rust_1_94 instead

```diff
diff --git a/pkgs/by-name/ze/zellij/package.nix b/pkgs/by-name/ze/zellij/package.nix
index a1fafe400388..b7fd9da13608 100644
--- a/pkgs/by-name/ze/zellij/package.nix
+++ b/pkgs/by-name/ze/zellij/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  rustPlatform,
+  rustPackages_1_94,
   fetchFromGitHub,
   mandown,
   installShellFiles,
@@ -13,7 +13,7 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+rustPackages_1_94.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zellij";
   version = "0.44.1";
```

I have confirmed it can also be built with `rustPackages_1_94`, if the maintainers prefer upgrading with a custom Rust toolchain despite the breaking changes, please let me know.
