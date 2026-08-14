From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] sbt: add an update script
Date: Fri, 14 Aug 2026 21:12:02 +0000
Message-ID: <552788.patch.a3e1a87d406a@nixpkgs.nixlore.dev>
In-Reply-To: <552788@nixpkgs.nixlore.dev>
References: <552788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552788/commits/a3e1a87d406abbeb7636b679627fe106a5512179
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-update already bumps sbt from its own version detection, but sbt
keeps 1.x and 2.x alive at once and ships them on the same day -- v2.0.6
and v1.12.15 both landed 2026-08-07. Anything keyed on the most recently
published release can therefore propose a downgrade, so this picks the
highest version out of the tags instead and refuses to go backwards.

The X.Y.Z filter drops release candidates. sbt does flag those as
prereleases on GitHub, but tags carry no such marker and v2.1.0-RC1 would
otherwise sort above v2.0.6.

$UPDATE_NIX_ATTR_PATH is ignored because sbt-with-scala-native is
sbt.overrideAttrs and inherits this passthru, while its meta.position
points at its own file rather than the one holding the version.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sb/sbt/package.nix |   6 ++
 pkgs/by-name/sb/sbt/update.nix  | 114 ++++++++++++++++++++++++++++++++
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/by-name/sb/sbt/update.nix

diff --git a/pkgs/by-name/sb/sbt/package.nix b/pkgs/by-name/sb/sbt/package.nix
index f55ccb8e8ef6..b32ffaeec1d3 100644
--- a/pkgs/by-name/sb/sbt/package.nix
+++ b/pkgs/by-name/sb/sbt/package.nix
@@ -7,6 +7,7 @@
   makeWrapper,
   zlib,
   ncurses,
+  callPackage,
   runCommand,
 }:
 
@@ -82,6 +83,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
+  passthru.updateScript = {
+    command = lib.getExe (callPackage ./update.nix { });
+    supportedFeatures = [ "commit" ];
+  };
+
   passthru.tests.version = runCommand "${finalAttrs.pname}-version" { } ''
     export HOME="$TMPDIR"
     ${lib.getExe finalAttrs.finalPackage} --version --allow-empty > version.txt
diff --git a/pkgs/by-name/sb/sbt/update.nix b/pkgs/by-name/sb/sbt/update.nix
new file mode 100644
index 000000000000..0e1c26693a6b
--- /dev/null
+++ b/pkgs/by-name/sb/sbt/update.nix
@@ -0,0 +1,114 @@
+{
+  writeShellApplication,
+  common-updater-scripts,
+  coreutils,
+  git,
+  gnugrep,
+  gnused,
+  jq,
+  nix,
+}:
+
+writeShellApplication {
+  name = "update-sbt";
+
+  runtimeInputs = [
+    common-updater-scripts
+    coreutils
+    git
+    gnugrep
+    gnused
+    jq
+    nix
+  ];
+
+  text = ''
+    # stdout is reserved for the JSON expected by the `commit` updateScript
+    # feature, everything else has to go to stderr.
+    #
+    # $UPDATE_NIX_ATTR_PATH is deliberately ignored: sbt-with-scala-native is
+    # sbt.overrideAttrs and so inherits this passthru, but its meta.position
+    # points at its own file while the version lives here.
+    attr_path=sbt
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
+    # Version-sorted tags rather than the releases/latest endpoint, which orders
+    # by publication date. sbt keeps 1.x and 2.x alive at once and ships them on
+    # the same day -- v2.0.6 and v1.12.15 both landed 2026-08-07 -- so the most
+    # recently published release is not the newest version.
+    #
+    # The X.Y.Z filter drops the release candidates: sbt does mark them
+    # prerelease on GitHub, but tags carry no such flag and v2.1.0-RC1 would
+    # otherwise sort above v2.0.6.
+    new_version=$(git -c 'versionsort.suffix=-' ls-remote --exit-code --refs \
+      --sort='version:refname' --tags "https://github.com/$repo.git" 'v*' \
+      | cut --delimiter='/' --fields=3 \
+      | sed 's/^v//' \
+      | grep -E '^[0-9]+\.[0-9]+\.[0-9]+$' \
+      | tail --lines=1)
+
+    if [[ -z "$new_version" ]]; then
+      echo "no plain vX.Y.Z tag found in $repo" >&2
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
+    url="https://github.com/$repo/releases/download/v$new_version/sbt-$new_version.tgz"
+    hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$url")")
+
+    # update-source-version edits in place with `sed -i.cmp` and only removes
+    # that backup when it succeeds, so a failure would otherwise leave both a
+    # half-edited package.nix and a stray package.nix.cmp behind.
+    backup=$(mktemp)
+    cp "$package_nix" "$backup"
+    trap 'cp "$backup" "$package_nix"; rm --force "$backup" "$package_nix.cmp"' EXIT
+
+    update-source-version "$attr_path" "$new_version" "$hash" >&2
+
+    trap - EXIT
+    rm --force "$backup"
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
