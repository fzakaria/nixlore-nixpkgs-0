From: "hellodword" <46193371+hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: match server revision to the published desktop release
Date: Mon, 26 Oct 2026 03:52:56 +0000
Message-ID: <579073.patch.99d82606b6c7@nixpkgs.nixlore.dev>
In-Reply-To: <579073@nixpkgs.nixlore.dev>
References: <579073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579073/commits/99d82606b6c797abf54f26cb06ad1a7f72fc4bed
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/update-vscode.sh | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
index 5c07cd0a83bd..eee260137ba5 100755
--- a/pkgs/applications/editors/vscode/update-vscode.sh
+++ b/pkgs/applications/editors/vscode/update-vscode.sh
@@ -41,7 +41,13 @@ for system in $systems; do
   update-source-version vscode $latestVersion $hash --system=$system --ignore-same-version --ignore-same-hash
 done
 
-rev=$(curl --fail --silent https://api.github.com/repos/Microsoft/vscode/git/ref/tags/$latestVersion | jq --raw-output .object.sha)
+# GitHub release tags can differ from the commit embedded in the published binaries.
+# Use the same normalized release version as the desktop download.
+downloadVersion=$(nix eval --raw -f . vscode.version --apply '(import ./lib).versions.pad 3')
+rev=$(curl --fail --silent --show-error \
+  "https://update.code.visualstudio.com/api/versions/$downloadVersion/linux-x64/stable" \
+  | jq --exit-status --raw-output --arg version "$downloadVersion" \
+    'select(.productVersion == $version) | .version | select(type == "string" and test("^[0-9a-f]{40}$"))')
 vscodeServerHash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url https://update.code.visualstudio.com/commit:$rev/server-linux-x64/stable))
 update-source-version vscode $rev $vscodeServerHash --version-key=rev --source-key=vscodeServer.src --ignore-same-version --ignore-same-hash
 
