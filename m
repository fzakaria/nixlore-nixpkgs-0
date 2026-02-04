From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] doc: Add npmHooks.npmConfigHook to reference
Date: Wed, 04 Feb 2026 23:33:19 +0000
Message-ID: <487075.patch.987a91a6273c@nixpkgs.nixlore.dev>
In-Reply-To: <487075@nixpkgs.nixlore.dev>
References: <487075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487075/commits/987a91a6273c4bbf0d5277961a9c5c1b0b43975b
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/index.md                   |  1 +
 doc/hooks/npm-config-hook.section.md | 41 ++++++++++++++++++++++++++++
 doc/redirects.json                   | 27 ++++++++++++++++++
 3 files changed, 69 insertions(+)
 create mode 100644 doc/hooks/npm-config-hook.section.md

diff --git a/doc/hooks/index.md b/doc/hooks/index.md
index e08766352032..6a16b4e65170 100644
--- a/doc/hooks/index.md
+++ b/doc/hooks/index.md
@@ -28,6 +28,7 @@ meson.section.md
 mpi-check-hook.section.md
 ninja.section.md
 npm-build-hook.section.md
+npm-config-hook.section.md
 patch-rc-path-hooks.section.md
 perl.section.md
 pkg-config.section.md
diff --git a/doc/hooks/npm-config-hook.section.md b/doc/hooks/npm-config-hook.section.md
new file mode 100644
index 000000000000..0b1298457605
--- /dev/null
+++ b/doc/hooks/npm-config-hook.section.md
@@ -0,0 +1,41 @@
+# npmHooks.npmConfigHook {#npm-config-hook}
+
+Hook for configuring packages that use npm.
+Primarily made for a multi-language environment.
+
+## Examples {#npm-config-hook-snippet}
+
+[](#npm-build-hook-example-snippet)
+
+## Variables controlling `npmConfigHook` {#npm-config-hook-variables}
+
+### `npmConfigHook` Exclusive Variables {#npm-config-hook-exclusive-variables}
+
+#### `npmDeps` {#npm-config-hook-deps}
+
+Derivation that contains the NPM package dependencies.
+Usually built with `fetchNpmDeps`.
+This attribute is required or the hook will abort the build.
+
+#### `makeCacheWritable` {#npm-config-hook-writable-cache}
+
+Whether to make the dependency cache writable prior to installing the dependencies.
+Don't set this unless npm tries to write to the cache directory.
+
+#### `npmInstallFlags` {#npm-config-hook-install-flags}
+
+Flags to pass to the {command}`npm ci` call for installing the dependencies to the build environment.
+Defaults to `--ignore-scripts`, which cannot be removed.
+This does not control anything with the `npmInstallHook`.
+
+#### `npmRebuildFlags` {#npm-config-hook-rebuild-flags}
+
+Flags to pass to the {command}`npm rebuild` command after the dependencies are installed to the environment.
+
+### Honored Variables {#npm-config-hook-honored-variables}
+
+The following variables are honored by the `npmConfigHook`.
+
+- [`npmWorkspace`](#javascript-buildNpmPackage-npmWorkspace)
+- [`npmFlags`](#javascript-buildNpmPackage-npmFlags)
+- `npmRoot`
diff --git a/doc/redirects.json b/doc/redirects.json
index e23ebc0ad514..16aea31242aa 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -233,6 +233,33 @@
   "npm-build-hook-variables": [
     "index.html#npm-build-hook-variables"
   ],
+  "npm-config-hook": [
+    "index.html#npm-config-hook"
+  ],
+  "npm-config-hook-deps": [
+    "index.html#npm-config-hook-deps"
+  ],
+  "npm-config-hook-exclusive-variables": [
+    "index.html#npm-config-hook-exclusive-variables"
+  ],
+  "npm-config-hook-honored-variables": [
+    "index.html#npm-config-hook-honored-variables"
+  ],
+  "npm-config-hook-install-flags": [
+    "index.html#npm-config-hook-install-flags"
+  ],
+  "npm-config-hook-rebuild-flags": [
+    "index.html#npm-config-hook-rebuild-flags"
+  ],
+  "npm-config-hook-snippet": [
+    "index.html#npm-config-hook-snippet"
+  ],
+  "npm-config-hook-variables": [
+    "index.html#npm-config-hook-variables"
+  ],
+  "npm-config-hook-writable-cache": [
+    "index.html#npm-config-hook-writable-cache"
+  ],
   "pkgs-replacevars": [
     "index.html#pkgs-replacevars",
     "index.html#pkgs-substituteall",
