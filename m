From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/javascript: note buildNpmPackage's patch phase runs in npmDeps
Date: Mon, 30 Nov 2026 01:55:51 +0000
Message-ID: <595325.patch.03f9c15811ba@nixpkgs.nixlore.dev>
In-Reply-To: <595325@nixpkgs.nixlore.dev>
References: <595325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595325/commits/03f9c15811bafb17a42d2b7a5c09a76678e8d9ab
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prePatch, patches and postPatch are forwarded to fetchNpmDeps, which
does not get nativeBuildInputs, so refer to tools by store path.
---
 doc/languages-frameworks/javascript.section.md | 18 ++++++++++++++++++
 doc/redirects.json                             |  3 +++
 2 files changed, 21 insertions(+)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index eb4e5587a3b1..4a55f3e00981 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -143,6 +143,24 @@ If these are not defined, `npm pack` may miss some files, and no binaries are pr
 * `nodejs`: The `nodejs` package to build against, using the corresponding `npm` shipped with that version of `node`. Defaults to `pkgs.nodejs`.
 * `npmDeps`: The dependencies used to build the npm package. Especially useful to not have to recompute workspace dependencies.
 
+#### Patching the project's `package.json` or `package-lock.json` files {#javascript-buildNpmPackage-patching}
+
+In `prePatch` and `postPatch`, refer to tools from `nativeBuildInputs` by their store path:
+
+```nix
+{
+  postPatch = ''
+    ${lib.getExe jq} '.version = "${finalAttrs.version}"' package.json > package.json.tmp
+    mv package.json.tmp package.json
+  '';
+}
+```
+
+`buildNpmPackage` passes `prePatch`, `patches` and `postPatch` to `fetchNpmDeps` unless you set `npmDeps`.
+`fetchNpmDeps` then fetches the dependencies from the patched `package-lock.json`.
+The patch phase therefore also runs in the `npmDeps` derivation.
+That derivation uses `stdenvNoCC` and does not get the package's `nativeBuildInputs`.
+
 #### prefetch-npm-deps {#javascript-buildNpmPackage-prefetch-npm-deps}
 
 `prefetch-npm-deps` is a Nixpkgs package that calculates the hash of the dependencies of an npm project ahead of time.
diff --git a/doc/redirects.json b/doc/redirects.json
index 84a24e4d9aae..0d351e33aa32 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -3972,6 +3972,9 @@
   "javascript-buildNpmPackage-arguments": [
     "index.html#javascript-buildNpmPackage-arguments"
   ],
+  "javascript-buildNpmPackage-patching": [
+    "index.html#javascript-buildNpmPackage-patching"
+  ],
   "javascript-buildNpmPackage-prefetch-npm-deps": [
     "index.html#javascript-buildNpmPackage-prefetch-npm-deps"
   ],
