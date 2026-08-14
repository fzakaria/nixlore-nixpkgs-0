From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] ammonite: rework update script
Date: Fri, 14 Aug 2026 21:04:36 +0000
Message-ID: <552781.patch.86783af97da7@nixpkgs.nixlore.dev>
In-Reply-To: <552781@nixpkgs.nixlore.dev>
References: <552781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552781/commits/86783af97da71c65d350f3411b0325c580f507ed
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It refreshed ammonite_2_12 and ammonite_2_13 only, so a bump left
ammonite_3_3 - which is what the plain ammonite attribute points at - on
the new version with its old hash. The variants are now one table the
script is generated from, so none can be missed.

It also drove git ls-remote off git@github.com:..., which needs an ssh key
and so could never have run for r-ryantm.

The rest is the shape the other Scala packages use: shellcheck at build
time, a downgrade guard, prose on stderr, package.nix restored if a
refresh fails partway, and the commit feature declared.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/development/tools/ammonite/default.nix | 154 +++++++++++++++-----
 1 file changed, 116 insertions(+), 38 deletions(-)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index a681158d4f5d..f7e93450ad80 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -3,27 +3,47 @@
   stdenv,
   fetchurl,
   jre,
-  writeScript,
+  writeShellApplication,
   common-updater-scripts,
-  git,
-  nix,
   coreutils,
+  git,
+  gnugrep,
   gnused,
+  jq,
+  nix,
   disableRemoteLogging ? true,
 }:
 
 let
-  repo = "git@github.com:com-lihaoyi/Ammonite.git";
+  owner = "com-lihaoyi";
+  repo = "Ammonite";
+
+  # One table for every variant, so the update script cannot refresh some and
+  # miss others; it used to skip ammonite_3_3, which is what `ammonite` is.
+  variants = {
+    ammonite_2_12 = {
+      scalaVersion = "2.12";
+      hash = "sha256-gMyTQDPmHsl6b3CBCsIHb/8z2FwL3+Txuz0siFgvSws=";
+    };
+    ammonite_2_13 = {
+      scalaVersion = "2.13";
+      hash = "sha256-NCB5ZuW+CqxFlYY10mF6TUHdZl1E8QFygPdyW2FtCe4=";
+    };
+    ammonite_3_3 = {
+      scalaVersion = "3.3";
+      hash = "sha256-H3/wjBDA8b+a+4FISohLQ10eB7VOMUqj+M39bZOefbw=";
+    };
+  };
 
   common =
-    { scalaVersion, sha256 }:
+    { scalaVersion, hash }:
     stdenv.mkDerivation rec {
       pname = "ammonite";
       version = "3.0.9";
 
       src = fetchurl {
-        url = "https://github.com/com-lihaoyi/Ammonite/releases/download/${version}/${scalaVersion}-${version}";
-        inherit sha256;
+        url = "https://github.com/${owner}/${repo}/releases/download/${version}/${scalaVersion}-${version}";
+        inherit hash;
       };
 
       dontUnpack = true;
@@ -54,28 +74,99 @@ let
 
       passthru = {
 
-        updateScript = writeScript "update.sh" ''
-          #!${stdenv.shell}
-          set -o errexit
-          PATH=${
-            lib.makeBinPath [
+        updateScript = {
+          command = lib.getExe (writeShellApplication {
+            name = "update-ammonite";
+
+            runtimeInputs = [
               common-updater-scripts
               coreutils
               git
+              gnugrep
               gnused
+              jq
               nix
-            ]
-          }
-          oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion ${pname}" | tr -d '"')"
-          latestTag="$(git -c 'versionsort.suffix=-' ls-remote --exit-code --refs --sort='version:refname' --tags ${repo} '*.*.*' | tail --lines=1 | cut --delimiter='/' --fields=3)"
-          if [ "$oldVersion" != "$latestTag" ]; then
-            update-source-version ${pname}_2_12 "$latestTag" --version-key=version --print-changes
-            sed -i "s|$latestTag|$oldVersion|g" "$(git rev-parse --show-toplevel)/pkgs/development/tools/ammonite/default.nix"
-            update-source-version ${pname}_2_13 "$latestTag" --version-key=version --print-changes
-          else
-            echo "${pname} is already up-to-date"
-          fi
-        '';
+            ];
+
+            text = ''
+              # stdout is reserved for the JSON expected by the `commit`
+              # updateScript feature, everything else has to go to stderr.
+              #
+              # $UPDATE_NIX_ATTR_PATH is deliberately ignored: one run refreshes
+              # every variant, and the driver would hand us whichever one it
+              # happened to walk into.
+              nixpkgs=$(git rev-parse --show-toplevel)
+              position=$(nix-instantiate --eval --raw --attr ammonite.meta.position "$nixpkgs")
+              package_nix="''${position%:*}"
+              old_version=$(nix-instantiate --eval --raw --attr ammonite.version "$nixpkgs")
+
+              new_version=$(git -c 'versionsort.suffix=-' ls-remote --exit-code --refs \
+                --sort='version:refname' --tags https://github.com/${owner}/${repo}.git '*.*.*' \
+                | cut --delimiter='/' --fields=3 \
+                | grep -E '^[0-9]+\.[0-9]+\.[0-9]+$' \
+                | tail --lines=1)
+
+              if [[ -z "$new_version" ]]; then
+                echo "no plain X.Y.Z tag found upstream" >&2
+                exit 1
+              fi
+
+              order=$(nix-instantiate --eval \
+                --expr "builtins.compareVersions \"$new_version\" \"$old_version\"")
+
+              case "$order" in
+                0)
+                  echo "ammonite is already at the latest version $new_version." >&2
+                  echo '[]'
+                  exit 0
+                  ;;
+                -1)
+                  echo "refusing to downgrade ammonite from $old_version to $new_version." >&2
+                  exit 1
+                  ;;
+              esac
+
+              # Every variant shares the one version literal and has its own hash,
+              # so put the file back if any of them fails partway.
+              backup=$(mktemp)
+              cp "$package_nix" "$backup"
+              trap 'cp "$backup" "$package_nix"; rm -f "$backup"' EXIT
+
+              refresh() {
+                local attr="$1" scala_version="$2" hash
+                hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url \
+                  "https://github.com/${owner}/${repo}/releases/download/$new_version/$scala_version-$new_version")")
+
+                # --ignore-same-version because the version literal is shared, so
+                # only the first call changes it.
+                update-source-version "$attr" "$new_version" "$hash" \
+                  --version-key=version --ignore-same-version >&2
+              }
+
+              ${lib.concatStrings (
+                lib.mapAttrsToList (attr: variant: ''
+                  refresh ${attr} ${variant.scalaVersion}
+                '') variants
+              )}
+
+              trap - EXIT
+              rm -f "$backup"
+
+              jq --null-input --compact-output \
+                --arg oldVersion "$old_version" \
+                --arg newVersion "$new_version" \
+                --arg file "$package_nix" \
+                '[ {
+                  attrPath: "ammonite",
+                  oldVersion: $oldVersion,
+                  newVersion: $newVersion,
+                  files: [ $file ],
+                  commitBody: "https://github.com/${owner}/${repo}/releases/tag/\($newVersion)"
+                } ]'
+            '';
+          });
+          supportedFeatures = [ "commit" ];
+        };
       };
 
       doInstallCheck = true;
@@ -107,17 +198,4 @@ let
       };
     };
 in
-{
-  ammonite_2_12 = common {
-    scalaVersion = "2.12";
-    sha256 = "sha256-gMyTQDPmHsl6b3CBCsIHb/8z2FwL3+Txuz0siFgvSws=";
-  };
-  ammonite_2_13 = common {
-    scalaVersion = "2.13";
-    sha256 = "sha256-NCB5ZuW+CqxFlYY10mF6TUHdZl1E8QFygPdyW2FtCe4=";
-  };
-  ammonite_3_3 = common {
-    scalaVersion = "3.3";
-    sha256 = "sha256-H3/wjBDA8b+a+4FISohLQ10eB7VOMUqj+M39bZOefbw=";
-  };
-}
+lib.mapAttrs (_: common) variants
