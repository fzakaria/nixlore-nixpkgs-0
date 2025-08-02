From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.atomic-calendar.revive: fix update script
Date: Sat, 02 Aug 2025 14:08:56 +0000
Message-ID: <430384.patch.5f66907eba03@nixpkgs.nixlore.dev>
In-Reply-To: <430384@nixpkgs.nixlore.dev>
References: <430384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430384/commits/5f66907eba03167cbfc0bbc793eaba53cbb7ddb7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script depends on jq, which was not provided in the
environment, which made nixpkgs-update fail.
---
 .../custom-lovelace-modules/atomic-calendar-revive/update.sh    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/update.sh b/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/update.sh
index 62d943291b4f..e3841f2a2feb 100755
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/update.sh
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix-update git
+#!nix-shell -i bash -p nix-update git jq
 # shellcheck shell=bash
 
 ROOT=$(git rev-parse --show-toplevel)
