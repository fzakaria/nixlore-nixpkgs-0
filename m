From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] olympus-unwrapped: only update to builds of the main branch
Date: Thu, 03 Dec 2026 11:11:58 +0000
Message-ID: <597032.patch.26ab0726f66b@nixpkgs.nixlore.dev>
In-Reply-To: <597032@nixpkgs.nixlore.dev>
References: <597032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597032/commits/26ab0726f66b8ecbc2048815aa81a969ed0186ed
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ol/olympus-unwrapped/update.sh | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/update.sh b/pkgs/by-name/ol/olympus-unwrapped/update.sh
index 35cf7c135025..c94d8edd0646 100755
--- a/pkgs/by-name/ol/olympus-unwrapped/update.sh
+++ b/pkgs/by-name/ol/olympus-unwrapped/update.sh
@@ -7,26 +7,23 @@ attr=olympus-unwrapped
 nix_file=$(nix-instantiate --eval --strict -A "$attr.meta.position" | sed -re 's/^"(.*):[0-9]+"$/\1/')
 
 api() {
-  curl -s "https://dev.azure.com/EverestAPI/Olympus/_apis/$1?api-version=7.1"
+  curl -sf "https://dev.azure.com/EverestAPI/Olympus/_apis/$1?api-version=7.1${2:-}"
 }
 
-pipeline_id=$(api pipelines | jq -r '
+pipeline_id=$(api pipelines | jq -er '
   .value
   | map(select(.name == "EverestAPI.Olympus"))
   | .[0].id
 ')
 
-run_id=$(api pipelines/$pipeline_id/runs | jq -r '
-  .value
-  | map(select(.result == "succeeded"))
-  | max_by(.finishedDate)
-  | .id
-')
-sed -i 's|buildId\s*=\s*".*";|buildId = "'$run_id'";|' $nix_file
+# Only consider builds of the main branch. The pipeline also builds pull requests.
+build=$(api build/builds "&definitions=$pipeline_id&branchName=refs/heads/main&resultFilter=succeeded&queryOrder=finishTimeDescending&\$top=1" | jq -e '.value[0]')
+
+build_id=$(echo "$build" | jq -er '.id')
+commit=$(echo "$build" | jq -er '.sourceVersion')
+version=$(echo "$build" | jq -er '.buildNumber')
 
-run=$(api pipelines/$pipeline_id/runs/$run_id)
-commit=$(echo "$run" | jq -r '.resources.repositories.self.version')
-version=$(echo "$run" | jq -r '.name')
+sed -i 's|buildId\s*=\s*".*";|buildId = "'$build_id'";|' $nix_file
 update-source-version $attr $version --rev=$commit
 
 "$(nix-build --attr $attr.fetch-deps --no-out-link)"
