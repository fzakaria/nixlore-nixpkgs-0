From: "ak2k" <19240940+ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Tue, 25 Aug 2026 01:06:26 +0000
Message-ID: <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
In-Reply-To: <556271@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271/commits/0846fd2fec047becede85b20b07619bd96dfc919
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: sarahec <11277967+sarahec@users.noreply.github.com>
Assisted-by: Claude Code (Claude Opus 5, claude-opus-5; Claude Opus 5.5, claude-opus-5-5; Claude Fable 5, claude-fable-5)
---
 doc/languages-frameworks/javascript.section.md  |  3 +++
 .../node/fetch-pnpm-deps/pnpm-config-hook.sh    | 17 +++++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 89fb94b0a238..eb4e5587a3b1 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -359,6 +359,9 @@ In case you are patching `package.json` or `pnpm-lock.yaml`, make sure to pass `
 
 If needed, set `dontPnpmConfigure = true;` to fully disable `pnpmConfigHook` without removing it from inputs manually.
 
+`pnpmConfigHook` deletes `.modules.yaml` and `.pnpm-workspace-state-v1.json` from every output, since they hold a build timestamp and path.
+Set `dontPnpmStripInstallState = true;` to keep them.
+
 #### pnpmBuildHook {#javascript-pnpm-pnpmBuildHook}
 
 The `pnpmBuildHook` in overrides the default build phase with `pnpm run <build-script>`.
diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
index 47c5221919ad..3c5348d7a7ae 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
+++ b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
@@ -122,3 +122,20 @@ pnpmConfigHook() {
 if [ -z "${dontPnpmConfigure-}" ]; then
   postConfigureHooks+=(pnpmConfigHook)
 fi
+
+# Does not replace deleting .modules.yaml before a later pnpm command.
+pnpmStripInstallState() {
+    local output prefixes=()
+    for output in $(getAllOutputNames); do
+        [ ! -e "${!output}" ] && continue
+        prefixes+=("${!output}")
+    done
+    # Impure files; see doc/languages-frameworks/javascript.section.md.
+    find "${prefixes[@]}" \
+        \( -name .modules.yaml -o -name .pnpm-workspace-state-v1.json \) \
+        -delete
+}
+
+if [ -z "${dontPnpmConfigure-}" ] && [ -z "${dontPnpmStripInstallState-}" ]; then
+  postFixupHooks+=(pnpmStripInstallState)
+fi
