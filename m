From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] stevia: fix updateScript url
Date: Wed, 18 Nov 2026 17:49:17 +0000
Message-ID: <590011.patch.ea38c1ee1ad0@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/ea38c1ee1ad082a7c2feac24a2febdfa2b417152
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source is a fetchFromGitLab on gitlab.gnome.org, whose src.url is a git URL, so nix-update cannot tell where to look for versions and stops with "Please specify the version". Give nix-update the GitLab API archive URL of the project. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/st/stevia/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stevia/package.nix b/pkgs/by-name/st/stevia/package.nix
index f21bd9af3927..0e43f9f0bc45 100644
--- a/pkgs/by-name/st/stevia/package.nix
+++ b/pkgs/by-name/st/stevia/package.nix
@@ -73,7 +73,11 @@ stdenv.mkDerivation (finalAttrs: {
     dconf
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--url=https://gitlab.gnome.org/api/v4/projects/World%2FPhosh%2Fstevia/repository/archive.tar.gz?sha=HEAD"
+    ];
+  };
 
   meta = {
     description = "User friendly on screen keyboard for Phosh";
