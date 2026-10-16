From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lixPackageSets.git.lix: set updateScript
Date: Fri, 16 Oct 2026 22:57:15 +0000
Message-ID: <575023.patch.24cdee8eb40b@nixpkgs.nixlore.dev>
In-Reply-To: <575023@nixpkgs.nixlore.dev>
References: <575023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575023/commits/24cdee8eb40be6fa998991ef8c17e8746056152a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/git.nix     |  2 ++
 .../package-management/lix/update-git.sh      | 31 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100755 pkgs/tools/package-management/lix/update-git.sh

diff --git a/pkgs/tools/package-management/lix/git.nix b/pkgs/tools/package-management/lix/git.nix
index 541a2bbac196..47e4b3cbae9b 100644
--- a/pkgs/tools/package-management/lix/git.nix
+++ b/pkgs/tools/package-management/lix/git.nix
@@ -18,4 +18,6 @@ rec {
     inherit src;
     hash = "sha256-a5XtutX+NS4wOqxeqbscWZMs99teKick5+cQfbCRGxQ=";
   };
+
+  updateScript = ./update-git.sh;
 }
diff --git a/pkgs/tools/package-management/lix/update-git.sh b/pkgs/tools/package-management/lix/update-git.sh
new file mode 100755
index 000000000000..6beb524e284b
--- /dev/null
+++ b/pkgs/tools/package-management/lix/update-git.sh
@@ -0,0 +1,31 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix
+set -eu
+
+script_dir="$(dirname "$(readlink -f "$0")")"
+filename="$script_dir/git.nix"
+temp_hash="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
+
+function update_version_and_rev() {
+    local commit_json="$(curl -s "https://git.lix.systems/api/v1/repos/lix-project/lix/commits?sha=main" | jq -r '.[0]')"
+    local old_sha="$(nix-instantiate --eval --raw -A "$UPDATE_NIX_ATTR_PATH.src.rev")"
+    local new_sha="$(echo "$commit_json" | jq -r '.sha')"
+    local date_of_commit="$(echo "$commit_json" | jq -r '.commit.committer.date')"
+    local short_date="$(date -d "$date_of_commit" +%Y%m%d)"
+    local version_json="$(curl -s "https://git.lix.systems/lix-project/lix/raw/commit/$new_sha/version.json")"
+    local old_version_prefix="$(nix-instantiate --eval --raw -A "$UPDATE_NIX_ATTR_PATH.version" | sed 's/_[0-9a-f]\{12\}//')"
+    local new_version_prefix=$(echo "$version_json" | jq -r '.version' | sed "s/-dev/-pre-$short_date/")
+    sed -i "s/$old_version_prefix/$new_version_prefix/" "$filename"
+    sed -i "s/$old_sha/$new_sha/" "$filename"
+}
+
+function update_hash() {
+    local old_hash="$(nix-instantiate --eval --raw -A "$2")"
+    sed -i "s/$old_hash/$temp_hash/" "$filename"
+    local new_hash="$(nix-build --no-out-link -A "$1" |& grep "got:" | cut -d':' -f2 | sed 's| ||g')"
+    sed -i "s/$temp_hash/$new_hash/" "$filename"
+}
+
+update_version_and_rev
+update_hash "$UPDATE_NIX_ATTR_PATH.src" "$UPDATE_NIX_ATTR_PATH.src.hash"
+update_hash "$UPDATE_NIX_ATTR_PATH.cargoDeps" "$UPDATE_NIX_ATTR_PATH.cargoDeps.vendorStaging.outputHash" --ignore-same-hash
