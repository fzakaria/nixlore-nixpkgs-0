From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] k3s: adapt variable names in update script
Date: Mon, 05 Jan 2026 08:39:30 +0000
Message-ID: <477079.patch.214ab3028fc4@nixpkgs.nixlore.dev>
In-Reply-To: <477079@nixpkgs.nixlore.dev>
References: <477079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477079/commits/214ab3028fc4a2c998e86119ccec92330676e1bf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream removed remaining references to drone, leading to changed
variable names in `scripts/git_version.sh`.

See
https://github.com/k3s-io/k3s/commit/96ed4393c11c88d54e5a2dc19d3d79aedf6561f2

(cherry picked from commit d1ed69618868c9a40e57ab0dde481f7492cc5c9d)
---
 pkgs/applications/networking/cluster/k3s/builder.nix      | 4 ++--
 pkgs/applications/networking/cluster/k3s/update-script.sh | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index 731e1e5955f8..fd968e386bbe 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -426,8 +426,8 @@ buildGoModule (finalAttrs: {
     rsync -a --no-perms --chmod u=rwX ${k3sRoot}/etc/ ./etc/
 
     export ARCH=$GOARCH
-    export DRONE_TAG="v${k3sVersion}"
-    export DRONE_COMMIT="${k3sCommit}"
+    export TAG="v${k3sVersion}"
+    export GITHUB_SHA="${k3sCommit}"
     # use ./scripts/package-cli to run 'go generate' + 'go build'
 
     ./scripts/package-cli
diff --git a/pkgs/applications/networking/cluster/k3s/update-script.sh b/pkgs/applications/networking/cluster/k3s/update-script.sh
index aced5253abf1..ac4209ee8490 100755
--- a/pkgs/applications/networking/cluster/k3s/update-script.sh
+++ b/pkgs/applications/networking/cluster/k3s/update-script.sh
@@ -35,8 +35,8 @@ K3S_REPO_SHA256=${PREFETCH_META%$'\n'*}
 
 cd "$K3S_STORE_PATH"
 # Set the DRONE variables as they are expected to be set in version.sh
-DRONE_TAG="$LATEST_TAG_NAME"
-DRONE_COMMIT="$K3S_COMMIT"
+TAG="$LATEST_TAG_NAME"
+GITHUB_SHA="$K3S_COMMIT"
 NO_DAPPER="" # Source git_version.sh in scripts/version.sh#L8
 source "${K3S_STORE_PATH}/scripts/version.sh"
 
