From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gearcoleco: 1.6.6 -> 1.7.6
Date: Thu, 12 Nov 2026 10:31:13 +0000
Message-ID: <587115.patch.6c96e15c5d5e@nixpkgs.nixlore.dev>
In-Reply-To: <587115@nixpkgs.nixlore.dev>
References: <587115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587115/commits/6c96e15c5d5e3769092caef74a11d7a00ba61508
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/drhelius/Gearcoleco/releases/tag/1.7.6

mkLibretroCore defaults to unstableGitUpdater, which fails on this
package since it fetches a release tag rather than a rev. Use
gitUpdater instead so the update bot can track upstream releases.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../li/libretroPackages/cores/gearcoleco.nix       | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix b/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
index 9b96f85a77c7..aeb716652005 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
@@ -2,18 +2,19 @@
   lib,
   fetchFromGitHub,
   gitMinimal,
+  gitUpdater,
   mkLibretroCore,
 }:
 
-mkLibretroCore {
+mkLibretroCore (finalAttrs: {
   core = "gearcoleco";
-  version = "1.6.6";
+  version = "1.7.6";
 
   src = fetchFromGitHub {
     owner = "drhelius";
     repo = "Gearcoleco";
-    tag = "1.6.6";
-    hash = "sha256-4zxHejYWlmVpeLxlTpbYSA34ICUBjiEXrH0WyWygdj8=";
+    tag = finalAttrs.version;
+    hash = "sha256-UJYHk+xuOYXQ2PHQw3SOSKeG775gVU1JCC7rOlejEZM=";
   };
 
   sourceRoot = "source/platforms/libretro";
@@ -26,10 +27,13 @@ mkLibretroCore {
     chmod -R u+w ../../src ../shared/dependencies/miniz
   '';
 
+  # mkLibretroCore defaults to unstableGitUpdater, which expects a `rev`
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     description = "ColecoVision emulator core for libretro";
     homepage = "https://github.com/drhelius/Gearcoleco";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ kaistarkk ];
   };
-}
+})
