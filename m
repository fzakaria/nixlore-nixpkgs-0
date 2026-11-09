From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] servo: 0.7.0 -> 0.8.0
Date: Mon, 09 Nov 2026 15:41:11 +0000
Message-ID: <585514.c6744229034@nixpkgs.nixlore.dev>
In-Reply-To: <585514@nixpkgs.nixlore.dev>
References: <585514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585514#issuecomment-6744229034
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can use `rustPackages_1_97.rustPlatform.buildRustPackage`?

```diff
diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 0be54cb23032..c2567a649c00 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  rustPlatform,
+  rustPackages_1_97,
   fetchFromGitHub,
   nix-update-script,

@@ -46,6 +46,8 @@
 }:

 let
+  inherit (rustPackages_1_97) rustPlatform;
+
   # match .python-version
   customPython = python311.withPackages (
     ps: with ps; [


```
