From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpvScripts.videoclip: fix update script
Date: Sun, 30 Nov 2025 15:38:06 +0000
Message-ID: <466596.patch.779ebbb70ea5@nixpkgs.nixlore.dev>
In-Reply-To: <466596@nixpkgs.nixlore.dev>
References: <466596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466596/commits/779ebbb70ea5296fc29e384200795e12f6c54d3c
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/videoclip.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/videoclip.nix b/pkgs/applications/video/mpv/scripts/videoclip.nix
index 445f58cb98fb..6092dac5145e 100644
--- a/pkgs/applications/video/mpv/scripts/videoclip.nix
+++ b/pkgs/applications/video/mpv/scripts/videoclip.nix
@@ -30,7 +30,9 @@ buildLua {
 
   scriptPath = ".";
   passthru.scriptName = "videoclip";
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
 
   meta = with lib; {
     description = "Easily create videoclips with mpv";
