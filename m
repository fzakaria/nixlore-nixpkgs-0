From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] typography: fix updateScript url
Date: Wed, 18 Nov 2026 20:06:40 +0000
Message-ID: <590055.patch.121e33b7a052@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/121e33b7a052c7aa59bb206293fd8e2fd4b1fd51
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source is a fetchFromGitLab on gitlab.gnome.org, whose src.url is a git URL, so nix-update cannot tell where to look for versions and stops with "Please specify the version". Give nix-update the GitLab API archive URL of the project. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/ty/typography/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/typography/package.nix b/pkgs/by-name/ty/typography/package.nix
index cbfc3d1a6b06..08c2426cf393 100644
--- a/pkgs/by-name/ty/typography/package.nix
+++ b/pkgs/by-name/ty/typography/package.nix
@@ -36,7 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--url=https://gitlab.gnome.org/api/v4/projects/World%2Fdesign%2Ftypography/repository/archive.tar.gz?sha=HEAD"
+    ];
+  };
 
   meta = {
     description = "Tool for looking up text styles";
