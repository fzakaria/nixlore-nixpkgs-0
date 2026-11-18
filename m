From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] mpvScripts.mpv-sub-select: fix updateScript to follow the branch
Date: Wed, 18 Nov 2026 17:49:14 +0000
Message-ID: <590011.patch.713d20405859@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/713d20405859383193e439f05305bb88aa017653
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is pinned to a commit (0-unstable-DATE) and the repository has no tags, so nix-update-script without arguments stops with "Please specify the version" and the update bot skips it. Pass --version=branch. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/mp/mpv/scripts/mpv-sub-select.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-sub-select.nix b/pkgs/by-name/mp/mpv/scripts/mpv-sub-select.nix
index 9b7570e52c8d..b4be1e3ff987 100644
--- a/pkgs/by-name/mp/mpv/scripts/mpv-sub-select.nix
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-sub-select.nix
@@ -28,7 +28,7 @@ buildLua (finalAttrs: {
     cp sub-select.json '${placeholder "out"}/share/mpv/script-opts'
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
     description = "An advanced conditional subtitle track selector for mpv player";
