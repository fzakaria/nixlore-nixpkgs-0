From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] n8n: fixes sorting by treating versions as numbers instead of strings
Date: Tue, 03 Mar 2026 10:47:43 +0000
Message-ID: <496172.patch.d60277995fbc@nixpkgs.nixlore.dev>
In-Reply-To: <496172@nixpkgs.nixlore.dev>
References: <496172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496172/commits/d60277995fbcf9af470c2b15a954ea08c2aee4df
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n8/n8n/update.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/n8/n8n/update.sh b/pkgs/by-name/n8/n8n/update.sh
index bcf02c247da9..066dae4bc0aa 100755
--- a/pkgs/by-name/n8/n8n/update.sh
+++ b/pkgs/by-name/n8/n8n/update.sh
@@ -2,6 +2,9 @@
 #!nix-shell --pure -i bash -p bash curl jq nix-update cacert git
 set -euo pipefail
 
-new_version="$(curl -s "https://api.github.com/repos/n8n-io/n8n/releases?per_page=30" | \
-  jq --raw-output 'map(select(.prerelease | not) | .tag_name) | sort | last | ltrimstr("n8n@")')"
+new_version="$(curl -s 'https://api.github.com/repos/n8n-io/n8n/releases?per_page=30' | \
+  jq -r '
+    map(select(.prerelease | not) | .tag_name | sub("^n8n@"; ""))
+    | sort_by(split(".") | map(tonumber)) | last
+    ')"
 nix-update n8n --version "$new_version"
