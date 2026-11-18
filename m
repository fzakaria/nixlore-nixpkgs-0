From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] mpvScripts.uosc-danmaku: fix updateScript to strip the v tag prefix
Date: Wed, 18 Nov 2026 18:19:00 +0000
Message-ID: <590018.patch.834d186e562e@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/834d186e562e8c2c48bb770579b4baed74c58575
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tags are v-prefixed (v2.1.0) but gitUpdater defaults to no prefix, so it keeps no tag (it only keeps tags that start with a digit) and the update script exits 1. Pass rev-prefix = "v", and ignore the -alpha/-beta/-rc tags (the newest tag is v2.2.0-alpha). No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/mp/mpv/scripts/uosc-danmaku.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/uosc-danmaku.nix b/pkgs/by-name/mp/mpv/scripts/uosc-danmaku.nix
index a177f5e9b68e..2a8a41984cce 100644
--- a/pkgs/by-name/mp/mpv/scripts/uosc-danmaku.nix
+++ b/pkgs/by-name/mp/mpv/scripts/uosc-danmaku.nix
@@ -31,7 +31,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+      ignoredVersions = "-(alpha|beta|rc)";
+    };
     scriptName = "uosc_danmaku";
   };
 
