From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] reversal-icon-theme: use unstableGitUpdater for the pinned commit
Date: Wed, 18 Nov 2026 20:06:45 +0000
Message-ID: <590055.patch.997affc60409@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/997affc60409b3e304c30109592e40930347ea32
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is pinned to a commit (0-unstable-DATE) and the repository has no tags, but gitUpdater only keeps tags that start with a digit, so it finds none and the bot stops with an empty tag list. unstableGitUpdater follows the latest commit and hardcodeZeroVersion keeps the 0-unstable-DATE format. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/re/reversal-icon-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reversal-icon-theme/package.nix b/pkgs/by-name/re/reversal-icon-theme/package.nix
index ef7cfcf649c8..ce7e2dfdf413 100644
--- a/pkgs/by-name/re/reversal-icon-theme/package.nix
+++ b/pkgs/by-name/re/reversal-icon-theme/package.nix
@@ -7,7 +7,7 @@
   adwaita-icon-theme,
   hicolor-icon-theme,
   numix-icon-theme-circle,
-  gitUpdater,
+  unstableGitUpdater,
   colorVariants ? [ ],
 }:
 
@@ -85,7 +85,7 @@ lib.checkListOfEnum "${pname}: color variants"
       runHook postInstall
     '';
 
-    passthru.updateScript = gitUpdater { };
+    passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
 
     meta = {
       description = "Colorful Design Rectangle icon theme";
