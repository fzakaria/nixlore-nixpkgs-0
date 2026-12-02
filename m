From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] removeBinaryBlobsHook: init
Date: Wed, 02 Dec 2026 11:33:40 +0000
Message-ID: <596565.patch.a18d058b1715@nixpkgs.nixlore.dev>
In-Reply-To: <596565@nixpkgs.nixlore.dev>
References: <596565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596565/commits/a18d058b171549db87ddf7f967f2aaaf51087f69
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202113340.rlquGaeenAk27SAQ5Hbb4kAzoA3J7-IxAxYXRZ2wQTg@z>

---
 pkgs/by-name/re/removeBinaryBlobsHook/hook.sh | 29 +++++++++++++++++++
 .../re/removeBinaryBlobsHook/package.nix      | 16 ++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/re/removeBinaryBlobsHook/hook.sh
 create mode 100644 pkgs/by-name/re/removeBinaryBlobsHook/package.nix

diff --git a/pkgs/by-name/re/removeBinaryBlobsHook/hook.sh b/pkgs/by-name/re/removeBinaryBlobsHook/hook.sh
new file mode 100644
index 000000000000..7ff42ad3f50f
--- /dev/null
+++ b/pkgs/by-name/re/removeBinaryBlobsHook/hook.sh
@@ -0,0 +1,29 @@
+# shellcheck shell=bash
+
+removeBinaryBlobsHook() {
+    echo Executing removeBinaryBlobsHook
+
+    local -a excludeArgs=()
+    local path
+
+    if [[ -n "${allowBinaryBlobPaths[*]-}" ]]; then
+        for path in "${allowBinaryBlobPaths[@]}"; do
+            path="./${path#./}"
+            excludeArgs+=( -path "$path" -prune -o )
+        done
+    fi
+
+    find . "${excludeArgs[@]}" -type f -print | while IFS= read -r checkfile; do
+        magic=$(@file@ -i -b "$checkfile")
+        if [[ "$magic" =~ application/vnd.microsoft.portable-executable || "$magic" =~ application/x-sharedlib || "$magic" =~ application/x-pie-executable || "$magic" =~ application/x-mach-binary ]]; then
+            echo "removing binary $checkfile with magic $magic..."
+            rm "$checkfile"
+        fi
+    done
+    echo Finished removeBinaryBlobsHook
+}
+
+if [[ -z "${dontRemoveBinaryBlobs-}" ]]; then
+    echo "Using removeBinaryBlobsHook"
+    prePatchHooks+=(removeBinaryBlobsHook)
+fi
diff --git a/pkgs/by-name/re/removeBinaryBlobsHook/package.nix b/pkgs/by-name/re/removeBinaryBlobsHook/package.nix
new file mode 100644
index 000000000000..db493e5df84e
--- /dev/null
+++ b/pkgs/by-name/re/removeBinaryBlobsHook/package.nix
@@ -0,0 +1,16 @@
+{
+  lib,
+  makeSetupHook,
+  file,
+}:
+makeSetupHook {
+  name = "remove-binary-blobs-hook";
+  substitutions = {
+    file = lib.getExe file;
+  };
+  meta = {
+    description = "remove binary blobs from packages";
+    maintainers = with lib.maintainers; [ grimmauld ];
+    license = lib.licenses.mit;
+  };
+} ./hook.sh
