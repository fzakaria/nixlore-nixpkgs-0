From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/51] git-annex: parallelize test suite
Date: Sun, 24 May 2026 16:55:14 +0000
Message-ID: <523682.patch.3b2f54505e86@nixpkgs.nixlore.dev>
In-Reply-To: <523682@nixpkgs.nixlore.dev>
References: <523682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523682/commits/3b2f54505e8696cd06f6ceb8733643810704e962
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses git-annex custom mechanism which deals global state correctly
---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index eae4e1c104f6..ab279e0a1a63 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1272,6 +1272,8 @@ builtins.intersectAttrs super {
           ln -sf git-annex git-remote-tor-annex
           PATH+=":$PWD"
 
+          checkFlagsArray+=("-J$NIX_BUILD_CORES")
+
           echo checkFlags: $checkFlags ''${checkFlagsArray:+"''${checkFlagsArray[@]}"}
 
           # Doesn't use Cabal's test mechanism
