From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] metals: add an update script
Date: Fri, 14 Aug 2026 21:08:01 +0000
Message-ID: <552786.patch.2d667874aaa6@nixpkgs.nixlore.dev>
In-Reply-To: <552786@nixpkgs.nixlore.dev>
References: <552786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552786/commits/2d667874aaa6c2a6bbb5fbec5988bcf9149cbb0a
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same script scalafmt and giter8 use, which needs no adjusting: it
reads the file to rewrite from meta.position and the GitHub repository
from meta.changelog, both of which this package now has.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/me/metals/package.nix |   6 ++
 pkgs/by-name/me/metals/update.nix  | 123 +++++++++++++++++++++++++++++
 2 files changed, 129 insertions(+)
 create mode 100644 pkgs/by-name/me/metals/update.nix

diff --git a/pkgs/by-name/me/metals/package.nix b/pkgs/by-name/me/metals/package.nix
index 1168fcded01a..1f46ab61b0a9 100644
--- a/pkgs/by-name/me/metals/package.nix
+++ b/pkgs/by-name/me/metals/package.nix
@@ -5,6 +5,7 @@
   jre,
   makeWrapper,
   setJavaClassPath,
+  callPackage,
   extraJavaOpts ? "-XX:+UseG1GC -XX:+UseStringDeduplication -Xss4m -Xms100m",
 }:
 
@@ -34,6 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = {
+    command = lib.getExe (callPackage ./update.nix { });
+    supportedFeatures = [ "commit" ];
+  };
+
   passthru.deps = stdenv.mkDerivation {
     name = "metals-deps-${finalAttrs.version}";
     buildCommand = ''
diff --git a/pkgs/by-name/me/metals/update.nix b/pkgs/by-name/me/metals/update.nix
new file mode 100644
index 000000000000..e63ef3648717
--- /dev/null
+++ b/pkgs/by-name/me/metals/update.nix
@@ -0,0 +1,123 @@
+{
+  writeShellApplication,
+  coreutils,
+  curl,
+  git,
+  gnused,
+  jq,
+  nix,
+}:
+
+writeShellApplication {
+  name = "update-metals";
+
+  runtimeInputs = [
+    coreutils
+    curl
+    git
+    gnused
+    jq
+    nix
+  ];
+
+  text = ''
+    # stdout is reserved for the JSON expected by the `commit` updateScript
+    # feature, everything else has to go to stderr.
+    attr_path="''${UPDATE_NIX_ATTR_PATH:-metals}"
+    nixpkgs=$(git rev-parse --show-toplevel)
+
+    eval_attr() {
+      nix-instantiate --eval --json --attr "$attr_path.$1" "$nixpkgs" | jq --raw-output .
+    }
+
+    position=$(eval_attr meta.position)
+    package_nix="''${position%:*}"
+    old_version=$(eval_attr version)
+    changelog=$(eval_attr meta.changelog)
+    repo=$(sed -n 's|^https://github.com/\([^/]*/[^/]*\)/.*|\1|p' <<< "$changelog")
+
+    if [[ -z "$repo" ]]; then
+      echo "could not read a GitHub repository out of meta.changelog: $changelog" >&2
+      exit 1
+    fi
+
+    auth=()
+    if [[ -n "''${GITHUB_TOKEN:-}" ]]; then
+      auth=(--header "Authorization: Bearer $GITHUB_TOKEN")
+    fi
+
+    release=$(curl --silent --show-error --fail "''${auth[@]}" \
+      "https://api.github.com/repos/$repo/releases/latest")
+    new_version=$(jq --raw-output '.tag_name // "" | ltrimstr("v")' <<< "$release")
+
+    # both versions end up inside Nix expressions below
+    version_pattern='^[0-9][0-9A-Za-z.+-]*$'
+
+    if [[ ! "$new_version" =~ $version_pattern ]]; then
+      echo "$repo published an implausible version: '$new_version'" >&2
+      exit 1
+    fi
+
+    if [[ ! "$old_version" =~ $version_pattern ]]; then
+      echo "$package_nix holds an implausible version: '$old_version'" >&2
+      exit 1
+    fi
+
+    order=$(nix-instantiate --eval \
+      --expr "builtins.compareVersions \"$new_version\" \"$old_version\"")
+
+    case "$order" in
+      0)
+        echo "$attr_path is already at the latest version $new_version." >&2
+        echo '[]'
+        exit 0
+        ;;
+      -1)
+        echo "refusing to downgrade $attr_path from $old_version to $new_version." >&2
+        exit 1
+        ;;
+    esac
+
+    # The dependency hash is only learnable from the failed build below, so edit
+    # first and restore on any failure.
+    backup=$(mktemp)
+    cp "$package_nix" "$backup"
+    trap 'cp "$backup" "$package_nix"; rm -f "$backup"' EXIT
+
+    sed -i "s|version = \"$old_version\"|version = \"$new_version\"|" "$package_nix"
+
+    if build_log=$(nix-build --no-out-link --attr "$attr_path" "$nixpkgs" 2>&1); then
+      echo "expected a hash mismatch for the new dependencies, but the build succeeded" >&2
+      exit 1
+    fi
+
+    new_hash=$(sed -n 's/^[[:space:]]*got:[[:space:]]*\(.*\)$/\1/p' <<< "$build_log" | head -1)
+
+    if [[ ! "$new_hash" =~ ^sha256-[A-Za-z0-9+/=]+$ ]]; then
+      echo "could not read the new dependency hash out of the build log:" >&2
+      echo "$build_log" >&2
+      exit 1
+    fi
+
+    sed -i "s|outputHash = \"[^\"]*\"|outputHash = \"$new_hash\"|" "$package_nix"
+
+    nix-build --no-out-link --attr "$attr_path" "$nixpkgs" > /dev/null
+
+    trap - EXIT
+    rm -f "$backup"
+
+    jq --null-input --compact-output \
+      --arg attrPath "$attr_path" \
+      --arg oldVersion "$old_version" \
+      --arg newVersion "$new_version" \
+      --arg file "$package_nix" \
+      --arg repo "$repo" \
+      '[ {
+        attrPath: $attrPath,
+        oldVersion: $oldVersion,
+        newVersion: $newVersion,
+        files: [ $file ],
+        commitBody: "https://github.com/\($repo)/releases/tag/v\($newVersion)"
+      } ]'
+  '';
+}
