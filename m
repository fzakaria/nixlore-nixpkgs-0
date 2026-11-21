From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aurralPlugins: init official plugins
Date: Sat, 21 Nov 2026 22:42:16 +0000
Message-ID: <591507.patch.d9c8682cc7d3@nixpkgs.nixlore.dev>
In-Reply-To: <591507@nixpkgs.nixlore.dev>
References: <591507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591507/commits/d9c8682cc7d3b272a1b7812d48bcb84ca1a1ad66
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.2-Astra medium
---
 pkgs/by-name/au/aurral/plugins.json      | 26 +++++++++++++
 pkgs/by-name/au/aurral/plugins.nix       | 47 ++++++++++++++++++++++++
 pkgs/by-name/au/aurral/update-plugins.sh | 46 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 4 files changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/au/aurral/plugins.json
 create mode 100644 pkgs/by-name/au/aurral/plugins.nix
 create mode 100755 pkgs/by-name/au/aurral/update-plugins.sh

diff --git a/pkgs/by-name/au/aurral/plugins.json b/pkgs/by-name/au/aurral/plugins.json
new file mode 100644
index 000000000000..63120b6bbbfa
--- /dev/null
+++ b/pkgs/by-name/au/aurral/plugins.json
@@ -0,0 +1,26 @@
+{
+  "tag": "2026-11-20",
+  "hash": "sha256-lWLLecrk9nvtW3yTEPeFULn2DGUnHFJDsFin3RXDR4s=",
+  "plugins": {
+    "lidarr": {
+      "name": "Lidarr",
+      "version": "0.3.0",
+      "description": "Downloads albums through Lidarr. Lidarr grabs and files each album in its own folder, and Aurral plays it from there."
+    },
+    "metadata": {
+      "name": "Metadata",
+      "version": "0.2.0",
+      "description": "Finishes the tags on new downloads and on albums you choose: embeds the cover, saves lyrics, adds release details from MusicBrainz, cleans out junk tags, and adds ReplayGain."
+    },
+    "road-trip": {
+      "name": "Road Trip",
+      "version": "0.2.1",
+      "description": "Turns Google Maps directions into a playlist as long as the drive, with songs named after the towns you pass and artists from those towns, in the order you reach them."
+    },
+    "setlists": {
+      "name": "Setlists",
+      "version": "0.1.0",
+      "description": "Imports setlist.fm links as playlists: one show in order, or an artist's current tour with every song played on it so far."
+    }
+  }
+}
diff --git a/pkgs/by-name/au/aurral/plugins.nix b/pkgs/by-name/au/aurral/plugins.nix
new file mode 100644
index 000000000000..192f352f1f24
--- /dev/null
+++ b/pkgs/by-name/au/aurral/plugins.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  aurral,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+let
+  index = lib.importJSON ./plugins.json;
+  src = fetchFromGitHub {
+    owner = "lklynet";
+    repo = "aurral-plugins";
+    inherit (index) tag hash;
+  };
+
+  mkPlugin =
+    id: plugin:
+    stdenvNoCC.mkDerivation {
+      pname = "aurral-plugin-${id}";
+      inherit (plugin) version;
+      inherit src;
+      strictDeps = true;
+      dontBuild = true;
+
+      installPhase = ''
+        runHook preInstall
+        mkdir -p "$out"
+        cp -r ${id}/. "$out/"
+        runHook postInstall
+      '';
+
+      passthru.pluginId = id;
+      passthru.updateScript = ./update-plugins.sh;
+
+      meta = {
+        description = "${plugin.name} plugin for Aurral";
+        longDescription = plugin.description;
+        homepage = "https://github.com/lklynet/aurral-plugins/tree/${src.tag}/${id}";
+        license = [ lib.licenses.mit ] ++ lib.optional (id == "metadata") lib.licenses.lgpl21Plus;
+        maintainers = with lib.maintainers; [
+          booxter
+          staticdev
+        ];
+        inherit (aurral.meta) platforms;
+      };
+    };
+in
+lib.mapAttrs mkPlugin index.plugins
diff --git a/pkgs/by-name/au/aurral/update-plugins.sh b/pkgs/by-name/au/aurral/update-plugins.sh
new file mode 100755
index 000000000000..7699a8093046
--- /dev/null
+++ b/pkgs/by-name/au/aurral/update-plugins.sh
@@ -0,0 +1,46 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p curl jq nix
+
+# shellcheck shell=bash
+set -euo pipefail
+shopt -s failglob
+
+repo=lklynet/aurral-plugins
+package_dir=pkgs/by-name/au/aurral
+
+discover_plugins() {
+    local manifest dir
+    for manifest in "$1"/*/manifest.json; do
+        dir=${manifest%/*}
+        if [[ ! -f "$dir/index.js" ]]; then
+            echo "Missing plugin entry point: $dir/index.js" >&2
+            return 1
+        fi
+
+        jq -ce --arg id "${dir##*/}" '
+            select(.id == $id and (.id | test("\\A[a-z0-9][a-z0-9-]*\\z")))
+            | select([.name, .version, .description] | all(type == "string"))
+            | {key: .id, value: {name, version, description}}
+        ' "$manifest" || {
+            echo "Invalid plugin manifest: $manifest" >&2
+            return 1
+        }
+    done
+}
+
+# Pin the latest release and unpack it in the Nix store.
+tag=$(curl -fsSL "https://api.github.com/repos/$repo/releases/latest" | jq -er '.tag_name')
+encoded_tag=$(jq -nr --arg tag "$tag" '$tag | @uri')
+source=$(nix --extra-experimental-features nix-command store prefetch-file --json --unpack \
+    --name source "https://github.com/$repo/archive/refs/tags/$encoded_tag.tar.gz")
+src=$(jq -er '.storePath' <<< "$source")
+source_hash=$(jq -er '.hash' <<< "$source")
+
+# Build the new index from the release manifests.
+tmp=$(mktemp -d "$package_dir/.update-plugins.XXXXXXXX")
+trap 'rm -rf -- "$tmp"' EXIT
+index=$tmp/plugins.json
+discover_plugins "$src" | jq -s --arg tag "$tag" --arg hash "$source_hash" \
+    '{tag: $tag, hash: $hash, plugins: (sort_by(.key) | from_entries)}' > "$index"
+
+mv -- "$index" "$package_dir/plugins.json"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84975494cd37..53e424529e3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1244,6 +1244,8 @@ with pkgs;
 
   arpack-mpi = arpack.override { useMpi = true; };
 
+  aurralPlugins = recurseIntoAttrs (callPackage ../by-name/au/aurral/plugins.nix { });
+
   authentik-outposts = recurseIntoAttrs (callPackages ../by-name/au/authentik/outposts.nix { });
 
   autoflake = with python3.pkgs; toPythonApplication autoflake;
