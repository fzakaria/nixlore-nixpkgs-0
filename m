From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] doc: Document nodejsInstallManuals
Date: Wed, 04 Feb 2026 23:33:22 +0000
Message-ID: <487075.patch.240a7b8804c8@nixpkgs.nixlore.dev>
In-Reply-To: <487075@nixpkgs.nixlore.dev>
References: <487075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487075/commits/240a7b8804c8a9ec1d33fe596fb9dc6e3e4901d5
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/index.md                          |  1 +
 doc/hooks/nodejs-install-manuals.section.md | 12 ++++++++++++
 doc/hooks/npm-build-hook.section.md         |  2 ++
 doc/redirects.json                          |  6 ++++++
 4 files changed, 21 insertions(+)
 create mode 100644 doc/hooks/nodejs-install-manuals.section.md

diff --git a/doc/hooks/index.md b/doc/hooks/index.md
index d0b039217a35..4ad60b22d1f3 100644
--- a/doc/hooks/index.md
+++ b/doc/hooks/index.md
@@ -28,6 +28,7 @@ meson.section.md
 mpi-check-hook.section.md
 ninja.section.md
 nodejs-install-executables.section.md
+nodejs-install-manuals.section.md
 npm-build-hook.section.md
 npm-config-hook.section.md
 npm-install-hook.section.md
diff --git a/doc/hooks/nodejs-install-manuals.section.md b/doc/hooks/nodejs-install-manuals.section.md
new file mode 100644
index 000000000000..454769e32b96
--- /dev/null
+++ b/doc/hooks/nodejs-install-manuals.section.md
@@ -0,0 +1,12 @@
+# nodejsInstallManuals {#nodejs-install-manuals}
+
+Detects manuals in Node.js packages, and attempts to install them in standard locations.
+This detection is done by inspecting the package.json of the project and finding any entries
+with type `man`.
+
+
+There are no ways currently to configure this hook.
+
+## Examples {#nodejs-install-manuals-example}
+
+[](#npm-build-hook-example-snippet)
diff --git a/doc/hooks/npm-build-hook.section.md b/doc/hooks/npm-build-hook.section.md
index 9e09af3589be..a3cda18b4449 100644
--- a/doc/hooks/npm-build-hook.section.md
+++ b/doc/hooks/npm-build-hook.section.md
@@ -15,6 +15,7 @@ Hook for building packages that use npm. Can be used in multi-language environme
   fetchNpmDeps,
   npmHooks,
   nodejsInstallExecutables,
+  nodejsInstallManuals,
   nodejs,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -33,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     nodejs
     nodejsInstallExecutables
+    nodejsInstallManuals
     npmHooks.npmConfigHook
     npmHooks.npmBuildHook
     npmHooks.npmInstallHook
diff --git a/doc/redirects.json b/doc/redirects.json
index d69908cb6bad..e9ea2e18f637 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -218,6 +218,12 @@
   "nodejs-install-executables-wrapper-args": [
     "index.html#nodejs-install-executables-wrapper-args"
   ],
+  "nodejs-install-manuals": [
+    "index.html#nodejs-install-manuals"
+  ],
+  "nodejs-install-manuals-example": [
+    "index.html#nodejs-install-manuals-example"
+  ],
   "nostrictaliasing": [
     "index.html#nostrictaliasing"
   ],
