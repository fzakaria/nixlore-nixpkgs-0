From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] sweet-nova: use unstableGitUpdater for the nova branch
Date: Wed, 18 Nov 2026 20:06:44 +0000
Message-ID: <590055.patch.11bb8fb3c2ec@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/11bb8fb3c2ec9965581736328dbe82bb9e807060
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is pinned to a commit of the nova branch (0-unstable-DATE), but gitUpdater looks at the release tags of the whole repository, so the bot asked update-source-version for the tag version and it stops: the old and new source hashes are the same, "Please fix the package's source URL to be dependent on version". Follow the nova branch with unstableGitUpdater and keep the 0-unstable-DATE format. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/sw/sweet-nova/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/sweet-nova/package.nix b/pkgs/by-name/sw/sweet-nova/package.nix
index b42184b10e40..37c7dd0bf308 100644
--- a/pkgs/by-name/sw/sweet-nova/package.nix
+++ b/pkgs/by-name/sw/sweet-nova/package.nix
@@ -1,6 +1,6 @@
 {
   fetchFromGitHub,
-  gitUpdater,
+  unstableGitUpdater,
   lib,
   stdenvNoCC,
 }:
@@ -40,7 +40,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = unstableGitUpdater {
+    branch = "nova";
+    hardcodeZeroVersion = true;
+  };
 
   meta = {
     description = "Dark and colorful, blurry theme for the KDE Plasma desktop";
