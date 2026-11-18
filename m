From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] warzone2100: fix updateScript to skip beta tags
Date: Wed, 18 Nov 2026 20:06:47 +0000
Message-ID: <590055.patch.78d84cb7f95c@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/78d84cb7f95c4e41382d12a73b0229e1e9bb81a2
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repository tags 4.7.0-beta1 and 4.7.0-beta2 next to the 4.7.0 release, and version sorting puts a -beta tag above its release, so gitUpdater picked 4.7.0-beta2 and the bot stopped on a 404 because the beta has no source archive on SourceForge. Ignore -alpha, -beta and -rc tags. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/wa/warzone2100/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
index 98a1d039783d..5e72b949fd89 100644
--- a/pkgs/by-name/wa/warzone2100/package.nix
+++ b/pkgs/by-name/wa/warzone2100/package.nix
@@ -150,6 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = gitUpdater {
     url = "https://github.com/Warzone2100/warzone2100";
+    ignoredVersions = "-(alpha|beta|rc)";
   };
 
   meta = {
