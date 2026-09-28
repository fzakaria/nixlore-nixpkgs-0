From: "Onni Hakala" <onni@flaky.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/subsonic: call logger from util-linux
Date: Mon, 28 Sep 2026 20:26:39 +0000
Message-ID: <568006.patch.776f8f95200f@nixpkgs.nixlore.dev>
In-Reply-To: <568006@nixpkgs.nixlore.dev>
References: <568006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568006/commits/776f8f95200fe376662fad9b38fc56e80d1660f5
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`logger` isn't on the service's default PATH, so with `set -e` the
/var/subsonic migration in preStart aborted.

Claude-Session: https://claude.ai/code/session_01NFjjzzesiZ517TYSeSM533
Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/misc/subsonic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/subsonic.nix b/nixos/modules/services/misc/subsonic.nix
index fb160497b56e..bf1e114b288c 100644
--- a/nixos/modules/services/misc/subsonic.nix
+++ b/nixos/modules/services/misc/subsonic.nix
@@ -139,7 +139,7 @@ in
                 [ -d "$oldHome" ] &&
                 [ $(${pkgs.coreutils}/bin/stat -c %u "$oldHome") -eq \
                     ${toString config.users.users.subsonic.uid} ]; then
-            logger Moving "$oldHome" to "${cfg.home}"
+            ${pkgs.util-linux}/bin/logger Moving "$oldHome" to "${cfg.home}"
             ${pkgs.coreutils}/bin/mv -T "$oldHome" "${cfg.home}"
         fi
 
