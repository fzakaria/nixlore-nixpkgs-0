From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] prismlauncher-unwrapped: fix updateScript to skip pre tags
Date: Wed, 18 Nov 2026 20:06:51 +0000
Message-ID: <590055.patch.73f188159b9a@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/73f188159b9a3deaf22d687b9479ccd6bddb1db6
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repository tags pre-releases as X.Y.Z-preN (12.0.0-pre1, 11.1.0-pre1), and nix-update does not treat -pre as a pre-release word, so the bot proposed 12.0.0-pre1. Only take plain X.Y.Z tags. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/pr/prismlauncher-unwrapped/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
index ae2c05e09475..4f73e10fe9a8 100644
--- a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
+++ b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
@@ -87,7 +87,9 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapQtApps = true;
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex=^(\\d+\\.\\d+\\.\\d+)$" ];
+    };
   };
 
   meta = {
