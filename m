From: "Tom Vincent" <git@tlvince.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soloist: 1.3.9 -> 1.3.10
Date: Fri, 30 Oct 2026 08:25:45 +0000
Message-ID: <580830.patch.bb8027958e04@nixpkgs.nixlore.dev>
In-Reply-To: <580830@nixpkgs.nixlore.dev>
References: <580830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580830/commits/bb8027958e04b3295f744d1fa82f80c6b90b8699
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soloist/package.nix | 10 ++++-----
 pkgs/by-name/so/soloist/update.sh   | 32 +++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/so/soloist/package.nix b/pkgs/by-name/so/soloist/package.nix
index f77e09dfabda..777ebed727d4 100644
--- a/pkgs/by-name/so/soloist/package.nix
+++ b/pkgs/by-name/so/soloist/package.nix
@@ -15,18 +15,18 @@ let
   # Machine snapshots; update.sh mints fresh ones on update.
   sources = {
     x86_64-linux = fetchurl {
-      url = "https://web.archive.org/web/20261015152245id_/https://soloist-builds.spotifycdn.com/soloist_release_x86_64.tar.gz";
-      hash = "sha256-/4XIdw5zvoVjQ4pHkpNIAJvfDPxhdFhBJMFGSjljijU=";
+      url = "https://web.archive.org/web/20261028155813id_/https://soloist-builds.spotifycdn.com/soloist_release_x86_64.tar.gz";
+      hash = "sha256-aphaWtAfIGQNfrmbjZD8NcPiiPireQ9molDhX9JtuyQ=";
     };
     aarch64-linux = fetchurl {
-      url = "https://web.archive.org/web/20261015152256id_/https://soloist-builds.spotifycdn.com/soloist_release_arm64.tar.gz";
-      hash = "sha256-2r/48K1cH0MtYS4K2myKUBBFKt4MxhF4+1woTc64VAI=";
+      url = "https://web.archive.org/web/20261030080148id_/https://soloist-builds.spotifycdn.com/soloist_release_arm64.tar.gz";
+      hash = "sha256-tI89QyRZJVVgn5s9OR/rYcA7vp9kg9ItXd+9Zq7JIu4=";
     };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "soloist";
-  version = "1.3.9";
+  version = "1.3.10";
 
   strictDeps = true;
   __structuredAttrs = true;
diff --git a/pkgs/by-name/so/soloist/update.sh b/pkgs/by-name/so/soloist/update.sh
index ff22c44de333..ae23a776d548 100755
--- a/pkgs/by-name/so/soloist/update.sh
+++ b/pkgs/by-name/so/soloist/update.sh
@@ -74,6 +74,34 @@ snapshotArchive() {
   echo "$snapshotUrl"
 }
 
+snapshotExists() {
+  local snapshotUrl="$1"
+  local timestamp="${snapshotUrl#https://web.archive.org/web/}"
+  local rollingUrl="${snapshotUrl#*id_/}"
+  local response
+
+  timestamp="${timestamp%%id_/*}"
+  response="$(curl --fail --silent --show-error --location \
+    --retry 3 --retry-delay 5 --retry-all-errors \
+    "https://web.archive.org/cdx/search/cdx?url=${rollingUrl}&output=json&fl=timestamp,statuscode&from=${timestamp}&to=${timestamp}")"
+  grep -q "\"${timestamp}\",\"200\"" <<<"$response"
+}
+
+waitForSnapshot() {
+  local snapshotUrl="$1"
+  local attempt
+
+  for attempt in {1..20}; do
+    if snapshotExists "$snapshotUrl"; then
+      return 0
+    fi
+    echo "Waiting for the Wayback Machine to persist the snapshot (attempt $attempt/20)..." >&2
+    sleep 30
+  done
+
+  return 1
+}
+
 fetchArchive x86_64-linux "https://soloist-builds.spotifycdn.com/${archives[x86_64-linux]}"
 
 version="${releases[x86_64-linux]}"
@@ -85,6 +113,10 @@ echo "Upstream release: $version" >&2
 
 for system in x86_64-linux aarch64-linux; do
   snapshots[$system]="$(snapshotArchive "https://soloist-builds.spotifycdn.com/${archives[$system]}")"
+  if ! waitForSnapshot "${snapshots[$system]}"; then
+    echo "update.sh: Wayback Machine did not persist the $system snapshot ${snapshots[$system]}; re-run to mint a new one" >&2
+    exit 1
+  fi
   fetchArchive "$system" "${snapshots[$system]}"
   if [[ "${releases[$system]}" != "$version" ]]; then
     echo "update.sh: $system snapshot is release ${releases[$system]}, expected $version; re-run once upstream is consistent" >&2
