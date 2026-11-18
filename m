From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] mpvScripts.bdanmaku: fix updateScript to follow the branch
Date: Wed, 18 Nov 2026 17:49:13 +0000
Message-ID: <590011.patch.6849e330e347@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/6849e330e347857893f5ecc1e4ec5d8c8f444687
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is pinned to a commit (0-unstable-DATE) and the repository has no tags, so nix-update-script without arguments stops with "Please specify the version" and the update bot skips it. Pass --version=branch. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/mp/mpv/scripts/bdanmaku.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/bdanmaku.nix b/pkgs/by-name/mp/mpv/scripts/bdanmaku.nix
index 05d8924e5e74..f4733e97a387 100644
--- a/pkgs/by-name/mp/mpv/scripts/bdanmaku.nix
+++ b/pkgs/by-name/mp/mpv/scripts/bdanmaku.nix
@@ -25,7 +25,7 @@ buildLua {
     (lib.makeBinPath [ biliass ])
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
     description = "Mpv plugin to correctly display Bilibili danmaku, powered by biliass";
