From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: add `withBreakingChanges` override parameter
Date: Mon, 28 Sep 2026 08:02:43 +0000
Message-ID: <567771.patch.847c87de24b9@nixpkgs.nixlore.dev>
In-Reply-To: <567771@nixpkgs.nixlore.dev>
References: <567771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567771/commits/847c87de24b991b6dacf9eb8fe8c2cd0b89d4c96
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git v3.0 is currently being planned upstream, and will include a variety
of breaking changes.  To allow those changes to be tested, add a
`withBreakingChanges` argument to the `git` package definition.

This flag isn't used anywhere in Nixpkgs: it's purely a convenience flag
for people like me who want to start testing the potentially breaking
changes before they're finally released with downstream overrides or
overlays.
---
 pkgs/by-name/gi/git/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index f20fdd8eaf3e..9c656cbfa85a 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -56,6 +56,7 @@
   cargo,
   rustc,
   nix-update-script,
+  withBreakingChanges ? false,
 }:
 
 assert osxkeychainSupport -> stdenv.hostPlatform.isDarwin;
@@ -269,7 +270,8 @@ stdenv.mkDerivation (finalAttrs: {
   # See https://github.com/Homebrew/homebrew-core/commit/dfa3ccf1e7d3901e371b5140b935839ba9d8b706
   ++ lib.optional stdenv.hostPlatform.isDarwin "TKFRAMEWORK=/nonexistent"
   # Starting with future Git version 3.0.0, rust will be mandatory. For now, it's optional.
-  ++ lib.optional (!rustSupport) "NO_RUST=YesPlease";
+  ++ lib.optional (!rustSupport) "NO_RUST=YesPlease"
+  ++ lib.optional withBreakingChanges "WITH_BREAKING_CHANGES=YesPlease";
 
   disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     stdenv.shellPackage
