From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graalvmPackages.graalvm-ce-musl: remove assert
Date: Mon, 21 Jul 2025 15:30:03 +0000
Message-ID: <427179.patch.1e97ae17b31a@nixpkgs.nixlore.dev>
In-Reply-To: <427179@nixpkgs.nixlore.dev>
References: <427179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427179/commits/1e97ae17b31adb31b98255d850e2fbdd822ec917
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will fail with an "musl is not supported on this system" anyway.
The difference is, that this error via `musl`'s `meta.platforms` can be
caught properly by CI, but the assert can not without ugly workarounds.
---
 .../compilers/graalvm/community-edition/buildGraalvm.nix         | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index df80f2fcc13e..004dfc4ef37a 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -23,7 +23,6 @@
   ...
 }@args:
 
-assert useMusl -> stdenv.hostPlatform.isLinux;
 let
   extraArgs = builtins.removeAttrs args [
     "lib"
