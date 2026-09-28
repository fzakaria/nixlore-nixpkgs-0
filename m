From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] git: only add a build compiler for cross builds with Rust
Date: Mon, 28 Sep 2026 17:43:38 +0000
Message-ID: <567961.patch.f6a576c3adae@nixpkgs.nixlore.dev>
In-Reply-To: <567961@nixpkgs.nixlore.dev>
References: <567961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567961/commits/f6a576c3adae0f63e3f94a84da311d09672b904a
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bbe694f8ea6f (git: Fix cross compilation, 2026-06-05) added
`buildPackages.stdenv.cc` to depsBuildBuild so that Cargo can link
Git's build.rs, as diagnosed in #523378.  Nothing else in the build
needs a build-platform compiler, so builds without Rust, such as
gitMinimal, don't need it either.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gi/git/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index ce3aa311effa..d175d671de79 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -196,7 +196,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # This is required for building the rust build.rs script when cross compiling
-  depsBuildBuild = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+  depsBuildBuild = lib.optionals (rustSupport && (stdenv.buildPlatform != stdenv.hostPlatform)) [
     buildPackages.stdenv.cc
   ];
 
