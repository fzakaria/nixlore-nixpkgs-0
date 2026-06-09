From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc: update docs for usage of npmHooks in hooks
Date: Tue, 09 Jun 2026 19:56:17 +0000
Message-ID: <530060.patch.49c7beba79da@nixpkgs.nixlore.dev>
In-Reply-To: <530060@nixpkgs.nixlore.dev>
References: <530060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530060/commits/49c7beba79da47f2a967cb0362a11879228f8588
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/npm-build-hook.section.md   | 43 ++++++++++++++++++++++++++-
 doc/hooks/npm-install-hook.section.md |  5 +++-
 doc/redirects.json                    |  3 ++
 3 files changed, 49 insertions(+), 2 deletions(-)

diff --git a/doc/hooks/npm-build-hook.section.md b/doc/hooks/npm-build-hook.section.md
index a3cda18b4449..f1083d4258b9 100644
--- a/doc/hooks/npm-build-hook.section.md
+++ b/doc/hooks/npm-build-hook.section.md
@@ -83,7 +83,48 @@ Controls the arguments to the {command}`npm run $npmBuildScript` command.
 
 #### `dontNpmBuild` {#npm-build-hook-dont}
 
-Disables `npmBuildHook` when enabled
+Disables running `npmBuildHook` when enabled.
+Allows usage of the hook logic outside of `buildPhase` via the bash command `npmBuildPhase`.
+Primarily for use in multi-language builds.
+
+:::{.example #ex-npm-build-hook-multilanguage}
+# npmHooks in multilanguage environments
+```nix
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  npmHooks,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rust-web-app";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "rusty-web-app";
+    repo = "cool-web-app";
+    tag = finalAttrs.version;
+    hash = lib.fakeHash;
+  };
+
+  cargoHash = lib.fakeHash;
+
+  nativeBuildInputs = [
+    npmHooks.npmConfigHook
+    npmHooks.npmBuildHook
+    npmHooks.npmInstallHook
+  ];
+
+  preBuild = ''
+    npmBuildPhase
+  '';
+
+  preInstall = ''
+    npmInstallPhase
+  '';
+})
+```
+:::
 
 ### Honored Variables {#npm-build-hook-honored-variables}
 
diff --git a/doc/hooks/npm-install-hook.section.md b/doc/hooks/npm-install-hook.section.md
index f099aec13b4a..83c234886513 100644
--- a/doc/hooks/npm-install-hook.section.md
+++ b/doc/hooks/npm-install-hook.section.md
@@ -25,7 +25,10 @@ Defaults to `--omit=dev --no-save` which cannot be modified.
 #### `dontNpmInstall` {#npm-install-hook-dont}
 
 Controls whether `npmInstallHook` is enabled or not.
-Defaults to `true`, so the hook will run.
+Primarily for use in multi-language environments. Allow disabling the setting of `installPhase`, and
+the core logic can then be called in `postInstall` or `preInstall` via `npmInstallPhase`.
+
+[](#ex-npm-build-hook-multilanguage)
 
 ### Honored Variables {#npm-install-hook-honored-variables}
 
diff --git a/doc/redirects.json b/doc/redirects.json
index 21e7d9a68d31..a56420ab4c86 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -105,6 +105,9 @@
   "ex-build-helpers-extendMkDerivation": [
     "index.html#ex-build-helpers-extendMkDerivation"
   ],
+  "ex-npm-build-hook-multilanguage": [
+    "index.html#ex-npm-build-hook-multilanguage"
+  ],
   "ex-pkgs-replace-vars": [
     "index.html#ex-pkgs-replace-vars",
     "index.html#ex-pkgs-substituteAll",
