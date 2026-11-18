From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] app-icon-preview: fix updateScript url
Date: Wed, 18 Nov 2026 17:49:18 +0000
Message-ID: <590011.patch.e0514029693b@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/e0514029693b7fca802bef60daabf2c48f1c1ca8
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source is a fetchFromGitLab on gitlab.gnome.org, whose src.url is a git URL, so nix-update cannot tell where to look for versions and stops with "Please specify the version". Give nix-update the GitLab API archive URL of the project. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/ap/app-icon-preview/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/app-icon-preview/package.nix b/pkgs/by-name/ap/app-icon-preview/package.nix
index 61a93b60fd89..8a7b6f61d8f1 100644
--- a/pkgs/by-name/ap/app-icon-preview/package.nix
+++ b/pkgs/by-name/ap/app-icon-preview/package.nix
@@ -49,7 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--url=https://gitlab.gnome.org/api/v4/projects/World%2Fdesign%2Fapp-icon-preview/repository/archive.tar.gz?sha=HEAD"
+    ];
+  };
 
   meta = {
     description = "Tool for designing applications icons";
