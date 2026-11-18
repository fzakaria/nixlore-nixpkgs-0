From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] libsignon-glib: fix updateScript url and version regex
Date: Wed, 18 Nov 2026 20:06:41 +0000
Message-ID: <590055.patch.bec7b29e9d87@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/bec7b29e9d87caf1072fbc3249d9b3ed90f2b458
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source is a fetchgit of gitlab.com/accounts-sso/libsignon-glib, so nix-update cannot tell where to look for versions and stops with "Please specify the version". Give it the GitLab API archive URL of the project. The project also has VERSION_x.y tags next to the x.y tags, which nix-update would pick as version VERSION_2.1, so only take plain x.y tags. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/li/libsignon-glib/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libsignon-glib/package.nix b/pkgs/by-name/li/libsignon-glib/package.nix
index 92d0d5e03a29..6f8501465053 100644
--- a/pkgs/by-name/li/libsignon-glib/package.nix
+++ b/pkgs/by-name/li/libsignon-glib/package.nix
@@ -70,7 +70,12 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--url=https://gitlab.com/api/v4/projects/accounts-sso%2Flibsignon-glib/repository/archive.tar.gz?sha=HEAD"
+        "--version-regex=^(\\d+\\.\\d+(?:\\.\\d+)?)$"
+      ];
+    };
   };
 
   meta = {
