From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: 19.4.0 -> 19.4.1
Date: Wed, 02 Dec 2026 11:47:27 +0000
Message-ID: <596386.rc4769030259@nixpkgs.nixlore.dev>
In-Reply-To: <596386.patch.0f59c277e3b2@nixpkgs.nixlore.dev>
References: <596386@nixpkgs.nixlore.dev> <596386.patch.0f59c277e3b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596386#discussion_r4769030259
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix

```suggestion
  addonName =
    let
      inherit (stdenv.hostPlatform) node;
    in
    "pi_natives.${node.platform}-${node.arch}.node";
```
^ DO NOT CLICK ON "apply" since the github ui is completely broken for suggestions outside the PR patched lines

Instead:
```diff
From 8ed26193160e406ea79996a80bcb6a6832abe1b5 Mon Sep 17 00:00:00 2001
From: Malix - Alix Brunet <alixbrunetcontact@gmail.com>
Date: Wed, 2 Dec 2026 13:00:21 +0100
Subject: [PATCH] omp: use node.arch directly for addonName

---
 pkgs/by-name/om/omp/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 5144737f01e9..37af00b58b97 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -27,10 +27,9 @@
 let
   addonName =
     let
-      inherit (stdenv.hostPlatform) node isx86_64;
-      arch = if isx86_64 then "x64-baseline" else node.arch;
+      inherit (stdenv.hostPlatform) node;
     in
-    "pi_natives.${node.platform}-${arch}.node";
+    "pi_natives.${node.platform}-${node.arch}.node";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-- 
2.56.0
```
consumable with `git am`
