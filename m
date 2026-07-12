From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/77] slack: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:05 +0000
Message-ID: <541166.patch.1246d6b04d79@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/1246d6b04d79f7f565ae8bb67c33219fe143f06f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slack/update.sh | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/by-name/sl/slack/update.sh b/pkgs/by-name/sl/slack/update.sh
index c54a9a5e7c29..1001f3e1c32a 100755
--- a/pkgs/by-name/sl/slack/update.sh
+++ b/pkgs/by-name/sl/slack/update.sh
@@ -6,25 +6,20 @@ set -euo pipefail
 cd $(readlink -e $(dirname "${BASH_SOURCE[0]}"))
 
 aarch64_darwin_data=$(curl -s 'https://slack.com/api/desktop.latestRelease?arch=arm64&variant=dmg')
-x86_64_darwin_data=$(curl -s 'https://slack.com/api/desktop.latestRelease?arch=x64&variant=dmg')
 x86_64_linux_data=$(curl -s 'https://slack.com/api/desktop.latestRelease?arch=x64&variant=deb')
 
 aarch64_darwin_version=$(jq -r .version <<< "$aarch64_darwin_data")
-x86_64_darwin_version=$(jq -r .version <<< "$x86_64_darwin_data")
 x86_64_linux_version=$(jq -r .version <<< "$x86_64_linux_data")
 
 aarch64_darwin_url=$(jq -r .download_url <<< "$aarch64_darwin_data")
-x86_64_darwin_url=$(jq -r .download_url <<< "$x86_64_darwin_data")
 x86_64_linux_url=$(jq -r .download_url <<< "$x86_64_linux_data")
 
 aarch64_darwin_hash=$(nix-prefetch-url "$aarch64_darwin_url")
-x86_64_darwin_hash=$(nix-prefetch-url "$x86_64_darwin_url")
 x86_64_linux_hash=$(nix-prefetch-url "$x86_64_linux_url")
 
 # use friendlier hashes
 
 aarch64_darwin_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$aarch64_darwin_hash")
-x86_64_darwin_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$x86_64_darwin_hash")
 x86_64_linux_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$x86_64_linux_hash")
 
 cat >sources.nix <<EOF
@@ -39,13 +34,6 @@ cat >sources.nix <<EOF
       hash = "$aarch64_darwin_hash";
     };
   };
-  x86_64-darwin = {
-    version = "$x86_64_darwin_version";
-    src = fetchurl {
-      url = "$x86_64_darwin_url";
-      hash = "$x86_64_darwin_hash";
-    };
-  };
   x86_64-linux = {
     version = "$x86_64_linux_version";
     src = fetchurl {
