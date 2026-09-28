From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] git: disallow the build shell that cross builds could actually leak
Date: Mon, 28 Sep 2026 17:43:34 +0000
Message-ID: <567961.patch.583f44baaaa6@nixpkgs.nixlore.dev>
In-Reply-To: <567961@nixpkgs.nixlore.dev>
References: <567961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567961/commits/583f44baaaa69a98a01b9295a270662539b4133c
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv.shellPackage` is bash-interactive, but the shell that stdenv
uses for builds and `patchShebangs --build` (`stdenv.shell`) is the
non-interactive `runtimeShellPackage`.  So when cross-compiling, the
disallowedReferences check was guarding against a store path that would
never leak, rather than the one that could.  Disallow the build
platform's `runtimeShellPackage` instead, as curl does.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gi/git/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 00c19afb8d36..ab02064a75ec 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -264,7 +264,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (!rustSupport) "NO_RUST=YesPlease";
 
   disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    stdenv.shellPackage
+    buildPackages.runtimeShellPackage
   ];
 
   postBuild = ''
