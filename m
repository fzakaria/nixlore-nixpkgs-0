From: "Michal Trybus" <komar007@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] marksman: switch to nix-update-script
Date: Wed, 26 Nov 2025 05:30:26 +0000
Message-ID: <465158.patch.a0a6530006bf@nixpkgs.nixlore.dev>
In-Reply-To: <465158@nixpkgs.nixlore.dev>
References: <465158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465158/commits/a0a6530006bfedc13e7f93ed3eb9a71e20d3b046
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marksman/package.nix |  3 ++-
 pkgs/by-name/ma/marksman/update.sh   | 18 ------------------
 2 files changed, 2 insertions(+), 19 deletions(-)
 delete mode 100755 pkgs/by-name/ma/marksman/update.sh

diff --git a/pkgs/by-name/ma/marksman/package.nix b/pkgs/by-name/ma/marksman/package.nix
index c93feca80cf9..18886083b262 100644
--- a/pkgs/by-name/ma/marksman/package.nix
+++ b/pkgs/by-name/ma/marksman/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildDotnetModule,
   dotnetCorePackages,
+  nix-update-script,
   versionCheckHook,
 }:
 
@@ -38,7 +39,7 @@ buildDotnetModule (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = ./update.sh;
+    updateScript = nix-update-script { };
   };
 
   nativeInstallCheckInputs = [ versionCheckHook ];
diff --git a/pkgs/by-name/ma/marksman/update.sh b/pkgs/by-name/ma/marksman/update.sh
deleted file mode 100755
index b17097e683c4..000000000000
--- a/pkgs/by-name/ma/marksman/update.sh
+++ /dev/null
@@ -1,18 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
-#shellcheck shell=bash
-
-set -eu -o pipefail
-
-version=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
-    https://api.github.com/repos/artempyanykh/marksman/releases/latest | jq -e -r .tag_name)
-old_version=$(nix-instantiate --eval -A marksman.version | jq -e -r)
-
-if [[ $version == "$old_version" ]]; then
-    echo "New version same as old version, nothing to do." >&2
-    exit 0
-fi
-
-update-source-version marksman "$version"
-
-$(nix-build -A marksman.fetch-deps --no-out-link)
