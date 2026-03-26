From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] n8n: fix update script
Date: Thu, 26 Mar 2026 09:08:48 +0000
Message-ID: <503681.patch.47329aa76c96@nixpkgs.nixlore.dev>
In-Reply-To: <503681@nixpkgs.nixlore.dev>
References: <503681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503681/commits/47329aa76c96d5f537363589047c5b868803825c
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream only published tags in the format of "n8n@1.2.3", but recently
they started publishing a "stable" tag which broke the script.
---
 pkgs/by-name/n8/n8n/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/n8/n8n/update.sh b/pkgs/by-name/n8/n8n/update.sh
index 066dae4bc0aa..74ce4a18986d 100755
--- a/pkgs/by-name/n8/n8n/update.sh
+++ b/pkgs/by-name/n8/n8n/update.sh
@@ -4,7 +4,7 @@ set -euo pipefail
 
 new_version="$(curl -s 'https://api.github.com/repos/n8n-io/n8n/releases?per_page=30' | \
   jq -r '
-    map(select(.prerelease | not) | .tag_name | sub("^n8n@"; ""))
+    map(select(.prerelease | not) | .tag_name | select(startswith("n8n@")) | sub("^n8n@"; ""))
     | sort_by(split(".") | map(tonumber)) | last
     ')"
 nix-update n8n --version "$new_version"
