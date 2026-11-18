From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] phoc: fix updateScript url
Date: Wed, 18 Nov 2026 17:49:15 +0000
Message-ID: <590011.patch.9cebd7fe0533@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/9cebd7fe0533ddcb553334541c4da11818f0b903
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source is a fetchFromGitLab on gitlab.gnome.org, whose src.url is a git URL, so nix-update cannot tell where to look for versions and stops with "Please specify the version". Give nix-update the GitLab API archive URL of the project. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/ph/phoc/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ph/phoc/package.nix b/pkgs/by-name/ph/phoc/package.nix
index a2b75c128f72..0f6bd84cf6a1 100644
--- a/pkgs/by-name/ph/phoc/package.nix
+++ b/pkgs/by-name/ph/phoc/package.nix
@@ -107,7 +107,11 @@ stdenv.mkDerivation (finalAttrs: {
       package = finalAttrs.finalPackage;
     };
     tests.dependency-versions = callPackage ./test-dependency-versions.nix { inherit gvdb; };
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--url=https://gitlab.gnome.org/api/v4/projects/World%2FPhosh%2Fphoc/repository/archive.tar.gz?sha=HEAD"
+      ];
+    };
   };
 
   meta = {
