From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bintools-wrapped: remove unused files
Date: Sun, 02 Aug 2026 22:26:12 +0000
Message-ID: <548599.patch.fe50089d06a9@nixpkgs.nixlore.dev>
In-Reply-To: <548599@nixpkgs.nixlore.dev>
References: <548599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548599/commits/fe50089d06a9c3cea8200ab961d4cebce638da5a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

References to these files (and required substitution variables) were removed in
https://github.com/NixOS/nixpkgs/pull/307880/changes/c922cb27b6f52f17a522d3a4940a8fc36fa5c246
---
 .../darwin-install_name_tool-wrapper.sh       | 49 ------------
 .../bintools-wrapper/darwin-strip-wrapper.sh  | 78 -------------------
 2 files changed, 127 deletions(-)
 delete mode 100755 pkgs/build-support/bintools-wrapper/darwin-install_name_tool-wrapper.sh
 delete mode 100755 pkgs/build-support/bintools-wrapper/darwin-strip-wrapper.sh

diff --git a/pkgs/build-support/bintools-wrapper/darwin-install_name_tool-wrapper.sh b/pkgs/build-support/bintools-wrapper/darwin-install_name_tool-wrapper.sh
deleted file mode 100755
index 376a7abfe41c..000000000000
--- a/pkgs/build-support/bintools-wrapper/darwin-install_name_tool-wrapper.sh
+++ /dev/null
@@ -1,49 +0,0 @@
-#! @shell@
-# shellcheck shell=bash
-
-set -eu -o pipefail +o posix
-shopt -s nullglob
-
-if (( "${NIX_DEBUG:-0}" >= 7 )); then
-    set -x
-fi
-
-source @signingUtils@
-
-extraAfter=()
-extraBefore=()
-params=("$@")
-
-input=
-
-pprev=
-prev=
-for p in \
-    ${extraBefore+"${extraBefore[@]}"} \
-    ${params+"${params[@]}"} \
-    ${extraAfter+"${extraAfter[@]}"}
-do
-    if [ "$pprev" != "-change" ] && [[ "$prev" != -* ]] && [[ "$p" != -* ]]; then
-        input="$p"
-    fi
-    pprev="$prev"
-    prev="$p"
-done
-
-# Optionally print debug info.
-if (( "${NIX_DEBUG:-0}" >= 1 )); then
-    # Old bash workaround, see above.
-    echo "extra flags before to @prog@:" >&2
-    printf "  %q\n" ${extraBefore+"${extraBefore[@]}"}  >&2
-    echo "original flags to @prog@:" >&2
-    printf "  %q\n" ${params+"${params[@]}"} >&2
-    echo "extra flags after to @prog@:" >&2
-    printf "  %q\n" ${extraAfter+"${extraAfter[@]}"} >&2
-fi
-
-@prog@ \
-    ${extraBefore+"${extraBefore[@]}"} \
-    ${params+"${params[@]}"} \
-    ${extraAfter+"${extraAfter[@]}"}
-
-sign "$input"
diff --git a/pkgs/build-support/bintools-wrapper/darwin-strip-wrapper.sh b/pkgs/build-support/bintools-wrapper/darwin-strip-wrapper.sh
deleted file mode 100755
index a67699547a6f..000000000000
--- a/pkgs/build-support/bintools-wrapper/darwin-strip-wrapper.sh
+++ /dev/null
@@ -1,78 +0,0 @@
-#! @shell@
-# shellcheck shell=bash
-
-set -eu -o pipefail +o posix
-shopt -s nullglob
-
-if (( "${NIX_DEBUG:-0}" >= 7 )); then
-    set -x
-fi
-
-source @signingUtils@
-
-extraAfter=()
-extraBefore=()
-params=("$@")
-
-output=
-inputs=()
-
-restAreFiles=
-prev=
-for p in \
-    ${extraBefore+"${extraBefore[@]}"} \
-    ${params+"${params[@]}"} \
-    ${extraAfter+"${extraAfter[@]}"}
-do
-    if [ "$restAreFiles" ]; then
-        inputs+=("$p")
-    else
-        case "$prev" in
-            -s|-R|-d|-arch)
-                # Unrelated arguments with values
-                ;;
-            -o)
-                # Explicit output
-                output="$p"
-                ;;
-            *)
-                # Any other orgument either takes no value, or is a file.
-                if [[ "$p" != -* ]]; then
-                    inputs+=("$p")
-                fi
-                ;;
-        esac
-
-        if [ "$p" == - ]; then
-            restAreFiles=1
-        fi
-    fi
-
-    prev="$p"
-done
-
-# Optionally print debug info.
-if (( "${NIX_DEBUG:-0}" >= 1 )); then
-    # Old bash workaround, see above.
-    echo "extra flags before to @prog@:" >&2
-    printf "  %q\n" ${extraBefore+"${extraBefore[@]}"}  >&2
-    echo "original flags to @prog@:" >&2
-    printf "  %q\n" ${params+"${params[@]}"} >&2
-    echo "extra flags after to @prog@:" >&2
-    printf "  %q\n" ${extraAfter+"${extraAfter[@]}"} >&2
-fi
-
-@prog@ \
-    ${extraBefore+"${extraBefore[@]}"} \
-    ${params+"${params[@]}"} \
-    ${extraAfter+"${extraAfter[@]}"}
-
-if [ "$output" ]; then
-    # Single explicit output
-    signIfRequired "$output"
-else
-    # Multiple inputs, rewritten in place
-    for input in "${inputs[@]}"; do
-      signIfRequired "$input"
-    done
-fi
