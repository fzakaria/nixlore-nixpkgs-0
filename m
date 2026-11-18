From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] smap: fix updateScript to skip release candidates
Date: Wed, 18 Nov 2026 20:06:53 +0000
Message-ID: <590055.patch.2efbbe618ad4@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/2efbbe618ad40c24f870f17e923c936d04b0c604
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repository has a 0.2.0-rc tag newer than the 0.1.12 release, and gitUpdater takes the highest tag, so the bot tried to update to the release candidate 0.2.0-rc, which does not build. Ignore tags that end in -rc. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/sm/smap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smap/package.nix b/pkgs/by-name/sm/smap/package.nix
index 6a1d38cf8132..7fe028a4d256 100644
--- a/pkgs/by-name/sm/smap/package.nix
+++ b/pkgs/by-name/sm/smap/package.nix
@@ -25,7 +25,7 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = gitUpdater { ignoredVersions = "-rc$"; };
 
   meta = {
     description = "Drop-in replacement for Nmap powered by shodan.io";
