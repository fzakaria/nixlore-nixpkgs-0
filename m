From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] liquidprompt: fix updateScript to strip the v tag prefix
Date: Wed, 18 Nov 2026 18:18:53 +0000
Message-ID: <590018.patch.2abd112af2c7@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/2abd112af2c7ff9373499f6d42a26898ec8d4e8d
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tags are v-prefixed (v2.2.1) but gitUpdater defaults to no prefix, so it keeps no tag (it only keeps tags that start with a digit) and the update script exits 1. Pass rev-prefix = "v", and ignore the -rc/-beta/-alpha tags (version sort ranks 2.3.0-rc.1 above 2.3.0). No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/li/liquidprompt/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liquidprompt/package.nix b/pkgs/by-name/li/liquidprompt/package.nix
index 7137d3fa7faa..9bde55f19bed 100644
--- a/pkgs/by-name/li/liquidprompt/package.nix
+++ b/pkgs/by-name/li/liquidprompt/package.nix
@@ -45,7 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    ignoredVersions = "-(alpha|beta|rc)";
+  };
 
   meta = {
     description = "Full-featured & carefully designed adaptive prompt for Bash & Zsh";
