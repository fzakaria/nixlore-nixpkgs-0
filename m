From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Fri, 08 Aug 2025 18:53:19 +0000
Message-ID: <425607.c3169009614@nixpkgs.nixlore.dev>
In-Reply-To: <425607@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#issuecomment-3169009614
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Review 2

**issue** (blocking): `updateScript` fails due to non-portable shebang.

Using  `nix-shell maintainers/scripts/update.nix --argstr skip-prompt true --argstr package kiro` throws an error as dependencies are not handled in a nix portable way. We need to use a nix-shell instead.

**Note**: The command above is how your update scripts should be tested as it's what is used for both maintainers and CI.

Diff for resolving (you can look at other `update.sh` scripts in-tree for more examples)

``` diff
diff --git a/pkgs/by-name/ki/kiro/update.sh b/pkgs/by-name/ki/kiro/update.sh
index b99a0bb284ee..3d35aefdb071 100755
--- a/pkgs/by-name/ki/kiro/update.sh
+++ b/pkgs/by-name/ki/kiro/update.sh
@@ -1,4 +1,5 @@
-#!/usr/bin/env bash
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnugrep gnused jq

 set -euo pipefail

@@ -25,16 +26,6 @@ error_exit() {
     exit 1
 }

-# Check dependencies
-check_dependencies() {
-    local deps=("curl" "jq" "nix")
-    for dep in "${deps[@]}"; do
-        if ! command -v "$dep" >/dev/null 2>&1; then
-            error_exit "Required dependency '$dep' not found"
-        fi
-    done
-}
-
 # Fetch metadata for a platform
 fetch_platform_info() {
     local url="$1"
@@ -121,9 +112,6 @@ generate_sources_json() {
 main() {
     echo "Starting Kiro update process..."

-    # Check dependencies
-    check_dependencies
-
     # Fetch metadata for all platforms
     echo "Fetching platform information..."
     for platform in "${!PLATFORM_URLS[@]}"; do

```
