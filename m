From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] palette: fix updateScript url
Date: Wed, 18 Nov 2026 17:49:19 +0000
Message-ID: <590011.patch.35851eb8d641@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/35851eb8d641f11ecab41bd1513e4d534dca3e5b
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source is a fetchFromGitLab on gitlab.gnome.org, whose src.url is a git URL, so nix-update cannot tell where to look for versions and stops with "Please specify the version". Give nix-update the GitLab API archive URL of the project. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/pa/palette/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/palette/package.nix b/pkgs/by-name/pa/palette/package.nix
index d6596b8a0dbe..d2177c20ab2b 100644
--- a/pkgs/by-name/pa/palette/package.nix
+++ b/pkgs/by-name/pa/palette/package.nix
@@ -38,7 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--url=https://gitlab.gnome.org/api/v4/projects/World%2Fdesign%2Fpalette/repository/archive.tar.gz?sha=HEAD"
+    ];
+  };
 
   meta = {
     description = "Colour Palette tool";
