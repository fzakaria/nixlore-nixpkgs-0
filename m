From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] _1password-cli: fix update script when PAGER has arguments
Date: Wed, 23 Sep 2026 13:19:28 +0000
Message-ID: <566193.patch.2d646c970e00@nixpkgs.nixlore.dev>
In-Reply-To: <566193@nixpkgs.nixlore.dev>
References: <566193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566193/commits/2d646c970e00e08ae88798d7c8629dc21e43c77e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xq pages its output through $PAGER and exec's it as a single binary, so
PAGER="less -FR" made it fail and leave the version empty. Pass
--no-pager and abort if no version was found.
---
 pkgs/by-name/_1/_1password-cli/update.sh | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/_1/_1password-cli/update.sh b/pkgs/by-name/_1/_1password-cli/update.sh
index 0ef07bf6ab48..bd476383eb15 100755
--- a/pkgs/by-name/_1/_1password-cli/update.sh
+++ b/pkgs/by-name/_1/_1password-cli/update.sh
@@ -27,7 +27,11 @@ replace_sha() {
   sed -i "s|\"$1\" \"sha256-.\{44\}\"|\"$1\" \"$2\"|" "$NIX_DRV"
 }
 
-CLI_VERSION="$(curl -Ls https://app-updates.agilebits.com/product_history/CLI2 | xq -q 'article:not(.beta) h3' | head -n1)"
+CLI_VERSION="$(curl -Ls https://app-updates.agilebits.com/product_history/CLI2 | xq --no-pager -q 'article:not(.beta) h3' | head -n1)"
+if [ -z "$CLI_VERSION" ]; then
+  echo "ERROR: failed to determine latest CLI version"
+  exit 1
+fi
 
 CLI_LINUX_AARCH64_SHA256=$(fetch_linux "$CLI_VERSION" "linux_arm64")
 CLI_LINUX_I686_SHA256=$(fetch_linux "$CLI_VERSION" "linux_386")
