From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] verifyDesktopItemsHook: init
Date: Sat, 29 Aug 2026 12:46:12 +0000
Message-ID: <557684.patch.c0606217fa3a@nixpkgs.nixlore.dev>
In-Reply-To: <557684@nixpkgs.nixlore.dev>
References: <557684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557684/commits/c0606217fa3a951382a33c82bb6b54d49467016e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ve/verifyDesktopItemsHook/hook.sh | 138 ++++++++++++++++++
 .../ve/verifyDesktopItemsHook/package.nix     |  20 +++
 .../standard-icon-names.txt                   |  20 +++
 3 files changed, 178 insertions(+)
 create mode 100644 pkgs/by-name/ve/verifyDesktopItemsHook/hook.sh
 create mode 100644 pkgs/by-name/ve/verifyDesktopItemsHook/package.nix
 create mode 100644 pkgs/by-name/ve/verifyDesktopItemsHook/standard-icon-names.txt

diff --git a/pkgs/by-name/ve/verifyDesktopItemsHook/hook.sh b/pkgs/by-name/ve/verifyDesktopItemsHook/hook.sh
new file mode 100644
index 000000000000..c8aaf3909169
--- /dev/null
+++ b/pkgs/by-name/ve/verifyDesktopItemsHook/hook.sh
@@ -0,0 +1,138 @@
+# shellcheck shell=bash
+
+verifyDesktopItemsGetKey() {
+    local key=$1 desktopFile=$2
+    @crudini@ --get "$desktopFile" "Desktop Entry" "$key" 2>/dev/null
+}
+
+verifyDesktopItemsGetExecutableName() {
+    local value=$1
+    if [[ "$value" == \"* ]]; then
+        printf '%s' "${value:1}" | sed -n 's/".*//p'
+    else
+        printf '%s' "$value" | awk '{print $1}'
+    fi
+}
+
+verifyDesktopItemsFindExecutable() {
+    local cmd=$1
+    [ -n "$cmd" ] || return 0
+
+    if [[ "$cmd" == /* ]]; then
+        [ -x "$cmd" ]
+    else
+        # shellcheck disable=SC2154 # outputBin is provided by stdenv
+        [ -x "${!outputBin}/bin/$cmd" ] || [ -x "${!outputBin}/sbin/$cmd" ]
+    fi
+}
+
+# https://specifications.freedesktop.org/icon-theme/latest/#directory_layout :
+#   "The image files must be one of the types: PNG, XPM, or SVG, and the
+#   extension must be '.png', '.xpm' or '.svg' (lower case)."
+#
+# `share/pixmaps` is not part of the Icon Theme Specification, but is
+# supported as a legacy fallback by e.g. GTK's icon lookup.
+verifyDesktopItemsFindIcon() {
+    local icon=$1
+    [ -n "$icon" ] || return 0
+
+    if [[ "$icon" == /* ]]; then
+        [ -e "$icon" ]
+        return
+    fi
+
+    # See https://specifications.freedesktop.org/icon-naming/latest/#names
+    grep -Fxq "$icon" "@standardIconNames@" && return 0
+
+    local output ext match
+    for output in $(getAllOutputNames); do
+        for ext in png svg xpm; do
+            [ -e "${!output}/share/pixmaps/$icon.$ext" ] && return 0
+        done
+    done
+
+    shopt -s globstar
+    for output in $(getAllOutputNames); do
+        for match in "${!output}"/share/icons/**/"$icon".*; do
+            case "$match" in
+                *.png | *.svg | *.xpm)
+                    shopt -u globstar
+                    return 0
+                    ;;
+            esac
+        done
+    done
+    shopt -u globstar
+
+    return 1
+}
+
+verifyDesktopItemsIsSkipped() {
+    local -n skipItemsRef=$1
+    local name=$2 item
+    for item in "${skipItemsRef[@]}"; do
+        [ "$item" = "$name" ] && return 0
+    done
+    return 1
+}
+
+verifyDesktopItemsHook() {
+    runHook preVerifyDesktopItems
+    echo "Executing verifyDesktopItemsPhase"
+
+    # shellcheck disable=SC2034 # read via verifyDesktopItemsIsSkipped's nameref
+    local -a skipItems=()
+    concatTo skipItems verifyDesktopItemsSkip
+
+    local failed=0 count=0 desktopFile key value cmd icon
+
+    for desktopFile in "${!outputBin}"/share/applications/*.desktop; do
+        if verifyDesktopItemsIsSkipped skipItems "$(basename "$desktopFile")"; then
+            echo "Skipping $desktopFile"
+            continue
+        fi
+
+        echo "Checking $desktopFile"
+        count=$((count + 1))
+
+        if ! @desktopFileValidate@ "$desktopFile"; then
+            failed=1
+            continue
+        fi
+
+        for key in Exec TryExec; do
+            value=$(verifyDesktopItemsGetKey "$key" "$desktopFile") || true
+            [ -n "$value" ] || continue
+
+            cmd=$(verifyDesktopItemsGetExecutableName "$value")
+            if ! verifyDesktopItemsFindExecutable "$cmd"; then
+                echo "verifyDesktopItemsHook: $key command '$cmd' referenced in $desktopFile was not found" >&2
+                failed=1
+            fi
+        done
+
+        icon=$(verifyDesktopItemsGetKey Icon "$desktopFile") || true
+        if [ -n "$icon" ] && ! verifyDesktopItemsFindIcon "$icon"; then
+            echo "verifyDesktopItemsHook: Icon '$icon' referenced in $desktopFile was not found" >&2
+            failed=1
+        fi
+    done
+
+    if [ "$count" -eq 0 ]; then
+        echo "verifyDesktopItemsHook: no desktop items found" >&2
+    else
+        echo "verifyDesktopItemsHook: verified $count desktop items"
+    fi
+
+    if [ "$failed" -ne 0 ]; then
+        echo "verifyDesktopItemsHook: one or more desktop items failed verification" >&2
+        exit 1
+    fi
+
+    runHook postVerifyDesktopItems
+    echo "Finished verifyDesktopItemsPhase"
+}
+
+if [[ -z "${dontVerifyDesktopItems-}" ]]; then
+    preInstallCheckHooks+=(verifyDesktopItemsHook)
+fi
diff --git a/pkgs/by-name/ve/verifyDesktopItemsHook/package.nix b/pkgs/by-name/ve/verifyDesktopItemsHook/package.nix
new file mode 100644
index 000000000000..5e8ddf703949
--- /dev/null
+++ b/pkgs/by-name/ve/verifyDesktopItemsHook/package.nix
@@ -0,0 +1,20 @@
+{
+  lib,
+  makeSetupHook,
+  buildPackages,
+}:
+
+makeSetupHook {
+  name = "verify-desktop-items-hook";
+  substitutions = {
+    crudini = lib.getExe buildPackages.crudini;
+    desktopFileValidate = lib.getExe' buildPackages.desktop-file-utils "desktop-file-validate";
+    standardIconNames = ./standard-icon-names.txt;
+  };
+
+  meta = {
+    description = "Verify that installed desktop items reference an existing executable and icon";
+    maintainers = with lib.maintainers; [ h7x4 ];
+    license = lib.licenses.mit;
+  };
+} ./hook.sh
diff --git a/pkgs/by-name/ve/verifyDesktopItemsHook/standard-icon-names.txt b/pkgs/by-name/ve/verifyDesktopItemsHook/standard-icon-names.txt
new file mode 100644
index 000000000000..bb9b351348ce
--- /dev/null
+++ b/pkgs/by-name/ve/verifyDesktopItemsHook/standard-icon-names.txt
@@ -0,0 +1,20 @@
+accessories-calculator
+accessories-character-map
+accessories-dictionary
+accessories-screenshot-tool
+accessories-text-editor
+help-browser
+multimedia-volume-control
+preferences-desktop-accessibility
+preferences-desktop-font
+preferences-desktop-keyboard
+preferences-desktop-locale
+preferences-desktop-multimedia
+preferences-desktop-screensaver
+preferences-desktop-theme
+preferences-desktop-wallpaper
+system-file-manager
+system-software-install
+system-software-update
+utilities-system-monitor
+utilities-terminal
