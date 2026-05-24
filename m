From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] n8n: fix update script
Date: Sun, 24 May 2026 12:44:00 +0000
Message-ID: <523609.patch.1c03a3fb2318@nixpkgs.nixlore.dev>
In-Reply-To: <523609@nixpkgs.nixlore.dev>
References: <523609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523609/commits/1c03a3fb23189a22771953a3b0e4e557a0c83944
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream added versions with -exp-\d suffix which broke the script.
Instead of adding another filter to the current query, let's try getting
the latest stable version instead.
IIRC previously they didn't correctly mark stable releases which is why
we didn't use this method.
---
 pkgs/by-name/n8/n8n/update.sh | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/n8/n8n/update.sh b/pkgs/by-name/n8/n8n/update.sh
index 74ce4a18986d..501aecf308f0 100755
--- a/pkgs/by-name/n8/n8n/update.sh
+++ b/pkgs/by-name/n8/n8n/update.sh
@@ -2,9 +2,7 @@
 #!nix-shell --pure -i bash -p bash curl jq nix-update cacert git
 set -euo pipefail
 
-new_version="$(curl -s 'https://api.github.com/repos/n8n-io/n8n/releases?per_page=30' | \
-  jq -r '
-    map(select(.prerelease | not) | .tag_name | select(startswith("n8n@")) | sub("^n8n@"; ""))
-    | sort_by(split(".") | map(tonumber)) | last
-    ')"
+new_version="$(curl -s ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} \
+  'https://api.github.com/repos/n8n-io/n8n/releases/latest' |
+  jq -r '.tag_name | sub("^n8n@"; "")')"
 nix-update n8n --version "$new_version"
