From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n8n: auto update to highest stable version
Date: Wed, 25 Feb 2026 19:05:23 +0000
Message-ID: <494119.patch.36ba0bc39add@nixpkgs.nixlore.dev>
In-Reply-To: <494119@nixpkgs.nixlore.dev>
References: <494119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494119/commits/36ba0bc39add16a360a1b81fdfc52cb36d91c1f5
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously it updated to the version that GitHub marked as latest, but
this could be a few versions behind sometimes.
---
 pkgs/by-name/n8/n8n/update.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/n8/n8n/update.sh b/pkgs/by-name/n8/n8n/update.sh
index 4b1a8961cf22..bcf02c247da9 100755
--- a/pkgs/by-name/n8/n8n/update.sh
+++ b/pkgs/by-name/n8/n8n/update.sh
@@ -2,5 +2,6 @@
 #!nix-shell --pure -i bash -p bash curl jq nix-update cacert git
 set -euo pipefail
 
-new_version="$(curl -s "https://api.github.com/repos/n8n-io/n8n/releases/latest" | jq --raw-output '.tag_name | ltrimstr("n8n@")')"
+new_version="$(curl -s "https://api.github.com/repos/n8n-io/n8n/releases?per_page=30" | \
+  jq --raw-output 'map(select(.prerelease | not) | .tag_name) | sort | last | ltrimstr("n8n@")')"
 nix-update n8n --version "$new_version"
