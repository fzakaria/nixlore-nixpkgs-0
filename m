From: "Alexander the OK" <34601766+shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupatch: build ed from buildInputs, not check inputs
Date: Wed, 18 Nov 2026 19:23:26 +0000
Message-ID: <590031.patch.7aee9892be64@nixpkgs.nixlore.dev>
In-Reply-To: <590031@nixpkgs.nixlore.dev>
References: <590031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590031/commits/7aee9892be64191bf7f915a956b00f7b2c28b7e9
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patch execs ed for ed-format patches and bakes the ed path into the
binary. ed as a nativeCheckInput meant doCheck = false dropped ed from
the builder PATH; nativeBuildInputs is wrong too, since it is a
build-platform input and cross builds would bake an ed for the build
machine, not the target.

buildInputs makes ed a target-platform input, used by native, musl
(doCheck = false) and cross builds. This changes the patch derivation
and CI computes a mass rebuild, hence the staging base.

Fixes #588597.

Assisted-by: OpenCode (Inkling 2 Small Free)
---
 pkgs/by-name/gn/gnupatch/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnupatch/package.nix b/pkgs/by-name/gn/gnupatch/package.nix
index 361365accfb3..1526d8cbf5c7 100644
--- a/pkgs/by-name/gn/gnupatch/package.nix
+++ b/pkgs/by-name/gn/gnupatch/package.nix
@@ -22,6 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
     sed -E -i -e '/bad-filenames/d' tests/Makefile.am
   '';
 
+  # patch spawns ed at runtime for in-place edits, so it cannot be a
+  # nativeCheckInput. It must be a target-platform input (buildInputs)
+  # so cross builds bake the ed for the target, not for the build machine.
+  buildInputs = [ ed ];
+
   nativeBuildInputs = [ autoreconfHook ];
 
   configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
@@ -29,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = stdenv.hostPlatform.libc != "musl";
-  nativeCheckInputs = [ ed ];
 
   strictDeps = true;
 
