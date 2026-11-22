From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gamemac: fix update script
Date: Sun, 22 Nov 2026 19:49:05 +0000
Message-ID: <591823.patch.8f7e56ea1036@nixpkgs.nixlore.dev>
In-Reply-To: <591823@nixpkgs.nixlore.dev>
References: <591823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591823/commits/8f7e56ea103615667222ba19084a022d06c4fe3f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ga/gamemac/update.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gamemac/update.sh b/pkgs/by-name/ga/gamemac/update.sh
index e12550fcc7d6..d8de7120e479 100755
--- a/pkgs/by-name/ga/gamemac/update.sh
+++ b/pkgs/by-name/ga/gamemac/update.sh
@@ -11,8 +11,8 @@ UA="Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, l
 DIRECT_URL=$(curl -fsSL -A "$UA" -w "%{url_effective}" -o /dev/null "$ROLLING_URL")
 CDN_URL="${DIRECT_URL%%\?*}"
 
-# Extract version from CDN filename (e.g. .../GameHub_en_0.8.328.dmg)
-VERSION=$(basename "$CDN_URL" | grep -oE '[0-9]+\.[0-9]+\.[0-9]+')
+# Extract version from the filename in the query string (e.g. ...filename%3D%22GameHub_en_0.8.328.dmg%22)
+VERSION=$(echo "$DIRECT_URL" | grep -oE 'GameHub_en_[0-9]+\.[0-9]+\.[0-9]+' | grep -oE '[0-9]+\.[0-9]+\.[0-9]+')
 
 CURRENT=$(grep 'version = ' package.nix | head -1 | grep -oE '"[0-9.]+"' | tr -d '"')
 if [ "$VERSION" = "$CURRENT" ]; then
