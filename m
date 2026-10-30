From: "Al Johri" <al.johri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemini-cli: 0.47.0 -> 0.67.0
Date: Fri, 30 Oct 2026 21:05:24 +0000
Message-ID: <581134.patch.26066a9b59e1@nixpkgs.nixlore.dev>
In-Reply-To: <581134@nixpkgs.nixlore.dev>
References: <581134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581134/commits/26066a9b59e11b1baeeee775439a8b635e0fe739
X-GitHub-Login: AlJohri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package-lock.json installs versions that exact pins in the workspace
package.json files reject, so npm tries to fetch the pinned versions and
fails offline with ENOTCACHED. Rewrite each exact pin to the locked
version with align-pins-to-lock.mjs from numtide/llm-agents.nix until
upstream fixes https://github.com/google-gemini/gemini-cli/issues/29820.

Changelog: https://github.com/google-gemini/gemini-cli/releases/tag/v0.67.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../ge/gemini-cli/align-pins-to-lock.mjs      | 41 +++++++++++++++++++
 pkgs/by-name/ge/gemini-cli/package.nix        | 14 +++++--
 2 files changed, 52 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ge/gemini-cli/align-pins-to-lock.mjs

diff --git a/pkgs/by-name/ge/gemini-cli/align-pins-to-lock.mjs b/pkgs/by-name/ge/gemini-cli/align-pins-to-lock.mjs
new file mode 100644
index 000000000000..8b065dde0ca0
--- /dev/null
+++ b/pkgs/by-name/ge/gemini-cli/align-pins-to-lock.mjs
@@ -0,0 +1,41 @@
+// From https://github.com/numtide/llm-agents.nix/blob/f2b28ba3d/packages/gemini-cli/align-pins-to-lock.mjs (MIT)
+// Align exact dependency pins in workspace package.json files to the versions
+// that package-lock.json actually resolves.
+//
+// gemini-cli's committed lockfile drifts from its workspace package.json files:
+// some packages pin an exact version (e.g. "tar": "7.5.8") that differs from
+// the version the lockfile installs (7.5.11). buildNpmPackage builds the
+// offline npm cache from the lockfile, so `npm ci` fails with ETARGET when a
+// pin cannot be satisfied. Rewriting the pins to the resolved versions keeps
+// package.json and the lockfile consistent without touching the cache.
+import { readFileSync, writeFileSync } from "node:fs";
+
+const lock = JSON.parse(readFileSync("package-lock.json", "utf8"));
+const pkgs = lock.packages;
+const exact = /^\d+\.\d+\.\d+$/;
+const sections = ["dependencies", "devDependencies", "optionalDependencies"];
+
+const resolve = (dir, name) =>
+  pkgs[`${dir}/node_modules/${name}`]?.version ??
+  pkgs[`node_modules/${name}`]?.version;
+
+for (const [dir, entry] of Object.entries(pkgs)) {
+  if (dir.includes("node_modules")) continue; // workspace roots only
+  const file = dir ? `${dir}/package.json` : "package.json";
+  let json = JSON.parse(readFileSync(file, "utf8"));
+  let changed = false;
+  for (const section of sections) {
+    const deps = json[section];
+    if (!deps) continue;
+    for (const [name, spec] of Object.entries(deps)) {
+      if (!exact.test(spec)) continue;
+      const resolved = resolve(dir, name);
+      if (resolved && resolved !== spec) {
+        deps[name] = resolved;
+        changed = true;
+        console.log(`align ${file}: ${name} ${spec} -> ${resolved}`);
+      }
+    }
+  }
+  if (changed) writeFileSync(file, JSON.stringify(json, null, 2) + "\n");
+}
diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index 2d9d3561760b..150198bd068d 100644
--- a/pkgs/by-name/ge/gemini-cli/package.nix
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -15,18 +15,18 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "gemini-cli";
-  version = "0.47.0";
+  version = "0.67.0";
 
   src = fetchFromGitHub {
     owner = "google-gemini";
     repo = "gemini-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pabav4ehssc3oQFuF4MgnSG7Ql1r5Y6n+ZzYbgh5tz8=";
+    hash = "sha256-+jOoJvY3FwDLzCYJq/RD5X81VMecLfGOnw+EnGkZpoM=";
   };
 
   nodejs = nodejs_22;
 
-  npmDepsHash = "sha256-Df1EVzKYWo5o2cvP3kFGcNKEuDu3fZno4OTKBe37IK8=";
+  npmDepsHash = "sha256-5j6uv8lsEhFSYsa96cDIf3lgTxetoWHSUn85Y5zZrbU=";
 
   dontPatchElf = stdenv.hostPlatform.isDarwin;
 
@@ -54,6 +54,14 @@ buildNpmPackage (finalAttrs: {
     # Remove node-pty dependency from packages/core/package.json
     ${jq}/bin/jq 'del(.optionalDependencies."node-pty")' packages/core/package.json > packages/core/package.json.tmp && mv packages/core/package.json.tmp packages/core/package.json
 
+    # package-lock.json installs versions that some exact workspace pins reject, so npm
+    # tries to fetch the pinned versions, which the offline cache lacks. Pin what the lock installs.
+    # https://github.com/google-gemini/gemini-cli/issues/29820
+    # node is absent in the npmDeps fetcher, which reads only the lockfile.
+    if command -v node > /dev/null; then
+      node ${./align-pins-to-lock.mjs}
+    fi
+
     # Prefer the Nix ripgrep binary by prepending it to candidate paths
     substituteInPlace packages/core/src/tools/ripGrep.ts \
       --replace-fail "const candidatePaths = [" "const candidatePaths = [\"${lib.getExe ripgrep}\", "
