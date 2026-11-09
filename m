From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: check for maintenance mode
Date: Mon, 09 Nov 2026 12:12:52 +0000
Message-ID: <585417.patch.c02d3e9f9955@nixpkgs.nixlore.dev>
In-Reply-To: <585417@nixpkgs.nixlore.dev>
References: <585417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585417/commits/c02d3e9f9955cd4a9b0a2c54bcd4d1a22824b58f
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And give a meaningful error message when it's enabled.

Fixes #579589
---
 nixos/modules/services/web-apps/nextcloud.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 0b7655b96b2e..b334dc3e4fab 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1441,6 +1441,15 @@ in
               script = ''
                 export OCC_BIN="${lib.getExe occ}"
 
+                if $OCC_BIN maintenance:mode | grep enabled; then
+                  echo "This is possibly the result of an earlier failed update."
+                  echo "nextcloud-setup performs commands that need maintenance mode to be disabled."
+                  echo "We will not disable maintenance mode on your behalf out of caution."
+                  echo "You can disable maintenance mode interactively with:"
+                  echo "  $OCC_BIN maintenance:mode --off"
+                  exit 1
+                fi
+
                 ${lib.optionalString (c.dbpassFile != null) ''
                   if [ -z "$(<"$CREDENTIALS_DIRECTORY/dbpass")" ]; then
                     echo "dbpassFile ${c.dbpassFile} is empty!"
