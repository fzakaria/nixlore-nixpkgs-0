From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graalvmPackages.graalvm-ce-musl: remove assert
Date: Tue, 22 Jul 2025 06:22:59 +0000
Message-ID: <427350.patch.e6db0aa05006@nixpkgs.nixlore.dev>
In-Reply-To: <427350@nixpkgs.nixlore.dev>
References: <427350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427350/commits/e6db0aa050068daad6ff1e73090babf5b2a7a317
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will fail with an "musl is not supported on this system" anyway.
The difference is, that this error via `musl`'s `meta.platforms` can be
caught properly by CI, but the assert can not without ugly workarounds.

(cherry picked from commit 1e97ae17b31adb31b98255d850e2fbdd822ec917)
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
