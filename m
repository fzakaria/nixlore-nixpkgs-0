From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: remove all-packages.nix overrides of packages defined in by-name (A-C)
Date: Thu, 11 Dec 2025 23:42:29 +0000
Message-ID: <469771.rc2612405617@nixpkgs.nixlore.dev>
In-Reply-To: <469771.patch.c475a2f94c71@nixpkgs.nixlore.dev>
References: <469771@nixpkgs.nixlore.dev> <469771.patch.c475a2f94c71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469771#discussion_r2612405617
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cope/package.nix b/pkgs/by-name/co/cope/package.nix

@mdaniels5757 Why wouldn't we refactor it like this instead:
```diff
diff --git a/pkgs/by-name/co/cope/package.nix b/pkgs/by-name/co/cope/package.nix
index 96fca7559..7e6547462 100644
--- a/pkgs/by-name/co/cope/package.nix
+++ b/pkgs/by-name/co/cope/package.nix
@@ -1,10 +1,13 @@
 {
   lib,
   fetchFromGitHub,
-  perl,
-  perlPackages,
+  perl538,
+  perl538Packages,
   makeWrapper,
 }:
+let perlPackages = perl538Packages;
+    perl = perl538;
+in
 perlPackages.buildPerlPackage {
   pname = "cope";
   version = "0-unstable-2025-06-20";
```
