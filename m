From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/38] fetchdocker: disable asserts
Date: Wed, 06 May 2026 22:22:45 +0000
Message-ID: <517462.patch.3e0c9dd2aca9@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/3e0c9dd2aca9db03b7b6258750c0cfa042be2fe9
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdocker/default.nix         | 6 ------
 pkgs/build-support/fetchdocker/generic-fetcher.nix | 6 ------
 2 files changed, 12 deletions(-)

diff --git a/pkgs/build-support/fetchdocker/default.nix b/pkgs/build-support/fetchdocker/default.nix
index d851f982086d..31feefa3d350 100644
--- a/pkgs/build-support/fetchdocker/default.nix
+++ b/pkgs/build-support/fetchdocker/default.nix
@@ -21,12 +21,6 @@ in
   image ? "${stripScheme registry}/${repository}/${imageName}:${tag}",
 }:
 
-# Make sure there are *no* slashes in the repository or container
-# names since we use these to make the output derivation name for the
-# nix-store path.
-assert null == lib.findFirst (c: "/" == c) null (lib.stringToCharacters repository);
-assert null == lib.findFirst (c: "/" == c) null (lib.stringToCharacters imageName);
-
 let
   # Abuse paths to collapse possible double slashes
   repoTag0 = toString (/. + "/${stripScheme registry}/${repository}/${imageName}");
diff --git a/pkgs/build-support/fetchdocker/generic-fetcher.nix b/pkgs/build-support/fetchdocker/generic-fetcher.nix
index aeca669a793f..1bce5ee3819a 100644
--- a/pkgs/build-support/fetchdocker/generic-fetcher.nix
+++ b/pkgs/build-support/fetchdocker/generic-fetcher.nix
@@ -20,12 +20,6 @@ in
   layerDigest ? "",
 }:
 
-# There must be no slashes in the repository or container names since
-# we use these to make the output derivation name for the nix store
-# path
-assert null == lib.findFirst (c: "/" == c) null (lib.stringToCharacters repository);
-assert null == lib.findFirst (c: "/" == c) null (lib.stringToCharacters imageName);
-
 # Only allow hocker-config and hocker-layer as fetchers for now
 assert (
   builtins.elem fetcher [
