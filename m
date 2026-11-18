From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] gitqlient: use unstableGitUpdater for the pinned commit
Date: Wed, 18 Nov 2026 20:06:56 +0000
Message-ID: <590055.patch.89172bb1f701@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/89172bb1f701b70445b07f34bdc4d079cf515228
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is pinned to a commit after the 1.6.3 tag (1.6.3-unstable-DATE: the tagged release does not install with cmake), but gitUpdater looks at the release tags only, so the bot asked update-source-version for 1.6.3 and it stops because the old and new source hashes are the same. unstableGitUpdater follows the latest commit; the v tags are matched with tagFormat because the repository also has a moving dev-latest tag. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/gi/gitqlient/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitqlient/package.nix b/pkgs/by-name/gi/gitqlient/package.nix
index 468779b5c886..ef0d0149f6ad 100644
--- a/pkgs/by-name/gi/gitqlient/package.nix
+++ b/pkgs/by-name/gi/gitqlient/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   qt6,
   cmake,
-  gitUpdater,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -35,8 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
   ];
 
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+    tagFormat = "v[0-9]*";
   };
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations"; # QCheckBox::stateChanged is deprecated
