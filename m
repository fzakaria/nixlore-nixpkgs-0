From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] labwc-tweaks: use gitUpdater for the tagged release
Date: Wed, 18 Nov 2026 20:06:37 +0000
Message-ID: <590055.patch.28a344cfc3d2@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/28a344cfc3d21c01c09155f816052c35d197e43a
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is a release tag (tag = version), but unstableGitUpdater looks for the newest commit and asks update-source-version to write a 0.2.0-unstable-DATE version with a commit rev. The source is fetched by tag, so the bot stops with "Failed to replace source revision". gitUpdater follows the release tags instead. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/la/labwc-tweaks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/labwc-tweaks/package.nix b/pkgs/by-name/la/labwc-tweaks/package.nix
index fa7e18588bac..9dcfbb2b52b4 100644
--- a/pkgs/by-name/la/labwc-tweaks/package.nix
+++ b/pkgs/by-name/la/labwc-tweaks/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   qt6,
   xkeyboard_config,
-  unstableGitUpdater,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace bin/gen-layout-list --replace-fail /usr/share/X11/xkb ${xkeyboard_config}/share/X11/xkb
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = gitUpdater { };
 
   meta = {
     homepage = "https://github.com/labwc/labwc-tweaks";
