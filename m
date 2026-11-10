From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] mpvScripts.youtube-upnext: fix updateScript, tags start with v
Date: Tue, 10 Nov 2026 03:33:44 +0000
Message-ID: <585891.patch.6cf867d2b2de@nixpkgs.nixlore.dev>
In-Reply-To: <585891@nixpkgs.nixlore.dev>
References: <585891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585891/commits/6cf867d2b2de57a355125161acd9d01348582f40
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/mp/mpv/scripts/youtube-upnext.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/youtube-upnext.nix b/pkgs/by-name/mp/mpv/scripts/youtube-upnext.nix
index 31a04caf87c6..7ae1e5ad394f 100644
--- a/pkgs/by-name/mp/mpv/scripts/youtube-upnext.nix
+++ b/pkgs/by-name/mp/mpv/scripts/youtube-upnext.nix
@@ -2,7 +2,7 @@
   buildLua,
   fetchFromGitHub,
   curl,
-  unstableGitUpdater,
+  gitUpdater,
   lib,
 }:
 
@@ -22,7 +22,7 @@ buildLua rec {
       --replace-fail '"curl"' '"${lib.getExe curl}"'
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
     description = "Userscript that allows you to play 'up next'/recommended youtube videos";
