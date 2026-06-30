From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git: fix update script
Date: Tue, 30 Jun 2026 16:34:13 +0000
Message-ID: <537119.patch.89cdf1a803f1@nixpkgs.nixlore.dev>
In-Reply-To: <537119@nixpkgs.nixlore.dev>
References: <537119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537119/commits/89cdf1a803f1754210b69696181b73d78a47b2c9
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing update script is clearly broken, since it's trying to
update the package definition in a file that hasn't existed for a long
time.  Replace it with a tested invocation of `nix-update`.
---
 pkgs/by-name/gi/git/package.nix | 13 ++++++++++++-
 pkgs/by-name/gi/git/update.sh   | 19 -------------------
 2 files changed, 12 insertions(+), 20 deletions(-)
 delete mode 100755 pkgs/by-name/gi/git/update.sh

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index bda0344badb9..53b6854f57f8 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -55,6 +55,7 @@
   rustSupport ? lib.meta.availableOn stdenv.hostPlatform rustc,
   cargo,
   rustc,
+  nix-update-script,
 }:
 
 assert osxkeychainSupport -> stdenv.hostPlatform.isDarwin;
@@ -616,7 +617,17 @@ stdenv.mkDerivation (finalAttrs: {
       };
     }
     // tests.fetchgit;
-    updateScript = ./update.sh;
+
+    # We get the source from the release packages, since that contains a few
+    # extra files that make the build easier without already having a Git
+    # installation.  We get the version from GitHub, however, as that provides
+    # a nicer API for checking what the latest version is.
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--url"
+        "https://github.com/git/git"
+      ];
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/gi/git/update.sh b/pkgs/by-name/gi/git/update.sh
deleted file mode 100755
index 7aa1e90d53b3..000000000000
--- a/pkgs/by-name/gi/git/update.sh
+++ /dev/null
@@ -1,19 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl common-updater-scripts jq git
-
-set -eu -o pipefail
-
-oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion git" | tr -d '"')"
-latestTag="$(git ls-remote --tags --sort="v:refname" https://github.com/git/git.git | grep -v '{}' | grep -v '\-rc' | tail -1 | sed 's|^.*/v\(.*\)|\1|')"
-targetVersion="${1:-$latestTag}"
-
-if [ ! "${oldVersion}" = "${targetVersion}" ]; then
-  update-source-version git "${targetVersion}"
-  nixpkgs="$(git rev-parse --show-toplevel)"
-  default_nix="$nixpkgs/pkgs/applications/version-management/git/default.nix"
-  nix-build -A git
-  git add "${default_nix}"
-  git commit -m "git: ${oldVersion} -> ${targetVersion}"
-else
-  echo "git is already up-to-date"
-fi
