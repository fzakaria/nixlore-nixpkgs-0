From: "Misaka13514" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode: fix update script
Date: Sun, 11 Jan 2026 07:07:25 +0000
Message-ID: <478946.patch.3330ad41bd25@nixpkgs.nixlore.dev>
In-Reply-To: <478946@nixpkgs.nixlore.dev>
References: <478946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478946/commits/3330ad41bd25dc3de3696af4202e14c96ef351f4
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GitHub API `releases/latest` endpoint sometimes lags behind the
actual release list. This change switches to fetching the release list
and filtering for the newest non-prerelease tag to ensure the update
script detects the actual latest version.
---
 pkgs/applications/editors/vscode/update-vscode.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
index d8796470c312..bb1562c0f3ce 100755
--- a/pkgs/applications/editors/vscode/update-vscode.sh
+++ b/pkgs/applications/editors/vscode/update-vscode.sh
@@ -3,7 +3,7 @@
 
 set -eou pipefail
 
-latestVersion=$(curl --fail --silent https://api.github.com/repos/Microsoft/vscode/releases/latest | jq --raw-output .tag_name)
+latestVersion=$(curl --fail --silent https://api.github.com/repos/Microsoft/vscode/releases | jq --raw-output 'map(select(.prerelease==false)) | .[].tag_name' | sort -V | tail -n1)
 currentVersion=$(nix eval --raw -f . vscode.version)
 
 echo "latest  version: $latestVersion"
