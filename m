From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.leanprover.lean4: build from source, bundle elan
Date: Mon, 03 Aug 2026 14:07:01 +0000
Message-ID: <548832.patch.061c9517f061@nixpkgs.nixlore.dev>
In-Reply-To: <548832@nixpkgs.nixlore.dev>
References: <548832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548832/commits/061c9517f061325d27a9eef0d1c1f8a7710ebd24
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extension shells out to `lean --version` when a Lean file is opened and,
finding nothing, displays a modal offering to download and install Lean's
version manager Elan itself.

Building from the upstream repository rather than repackaging the Marketplace
vsix makes it possible to patch the extension to fall back to the `elan` already
packaged in nixpkgs. Setting a default for the user-facing
`lean4.envPathExtensions` option would have been enough to silence the modal,
but that option can only prepend, so it would shadow any Lean toolchain the
user already has on their PATH, and it would be silently dropped as soon as the
user set the option themselves.

Assisted-by: Claude:opus-5
---
 .../extensions/leanprover.lean4/default.nix   | 115 +++++++++++++++++-
 .../sync-glob-version-with-lockfile.patch     |  35 ++++++
 .../leanprover.lean4/use-builtin-elan.patch   |  29 +++++
 3 files changed, 173 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/leanprover.lean4/sync-glob-version-with-lockfile.patch
 create mode 100644 pkgs/applications/editors/vscode/extensions/leanprover.lean4/use-builtin-elan.patch

diff --git a/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix b/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix
index beced777a654..f3709e551cd1 100644
--- a/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix
@@ -1,14 +1,117 @@
 {
   lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  clang_20,
+  elan,
+  libsecret,
+  nix-update-script,
+  nodejs,
+  npmHooks,
+  pkg-config,
+  replaceVars,
+  strip-nondeterminism,
   vscode-utils,
 }:
 
-vscode-utils.buildVscodeMarketplaceExtension {
-  mktplcRef = {
-    name = "lean4";
-    publisher = "leanprover";
+let
+  vsix = stdenv.mkDerivation (finalAttrs: {
+    name = "leanprover-lean4-${finalAttrs.version}.vsix";
+    pname = "leanprover-lean4-vsix";
     version = "0.0.239";
-    hash = "sha256-6XqjmClUzmyz1nkp/bLv5+F9cj7ZCp4+uAGIJgLDi+o=";
+
+    src = fetchFromGitHub {
+      owner = "leanprover";
+      repo = "vscode-lean4";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-aa3AFcxGpJMiKcoZbb5bhRglFpA2cXeUMjg/yWRyg94=";
+    };
+
+    npmDeps = fetchNpmDeps {
+      name = "${finalAttrs.pname}-npm-deps";
+      inherit (finalAttrs) src;
+      # `npmConfigHook` diffs the lockfile in the unpacked source against the one
+      # recorded here, so any patch that touches the lockfile has to be applied
+      # on both sides.
+      patches = [ ./sync-glob-version-with-lockfile.patch ];
+      fetcherVersion = 2;
+      hash = "sha256-wjimqeiqeXpHFsfarxdb2KRMAeS7X3VrXEpjb3HJv/A=";
+    };
+
+    buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libsecret ];
+
+    nativeBuildInputs = [
+      nodejs
+      nodejs.python
+      npmHooks.npmConfigHook
+      strip-nondeterminism
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      clang_20 # clang_21 breaks @vscode/vsce's optional dependency keytar
+    ];
+
+    patches = [
+      # Upstream's package-lock.json pins `glob` 11.0.1 in the `vscode-lean4`
+      # workspace while its package.json asks for `^10.4.5`. `npm ci` tries to
+      # resolve the range against the registry, and the offline cache only holds
+      # the versions the lockfile mentions, so the build fails. Make the manifest
+      # agree with the lockfile so that no resolution is needed.
+      #
+      # Identical to the upstream fix; drop this, along with the copy in
+      # `npmDeps.patches`, once a release containing it is packaged here.
+      # TODO: link the upstream pull request.
+      ./sync-glob-version-with-lockfile.patch
+
+      # Opening a Lean file with no `lean` on the PATH makes the extension offer
+      # to download and install Lean's version manager Elan itself. Teach it to
+      # fall back to an Elan supplied at build time instead, so that no
+      # out-of-band installation is needed.
+      (replaceVars ./use-builtin-elan.patch { elan = lib.getBin elan; })
+    ];
+
+    strictDeps = true;
+
+    env.NX_DAEMON = "false";
+
+    buildPhase = ''
+      runHook preBuild
+
+      npm run build
+      # `vsce package` must run from the extension's own workspace, not the
+      # repository root.
+      (cd vscode-lean4 && npx vsce package --out $out)
+      # `vsce` stamps every zip entry with the current time, so the vsix is not
+      # reproducible as it comes out.
+      strip-nondeterminism --type zip $out
+
+      runHook postBuild
+    '';
+  });
+in
+vscode-utils.buildVscodeExtension (finalAttrs: {
+  pname = "leanprover-lean4";
+  inherit (finalAttrs.src) version;
+
+  vscodeExtPublisher = "leanprover";
+  vscodeExtName = "lean4";
+  vscodeExtUniqueId = "${finalAttrs.vscodeExtPublisher}.${finalAttrs.vscodeExtName}";
+
+  src = vsix;
+
+  # The `elan` path that `use-builtin-elan.patch` bakes into the bundle only
+  # survives as a registered store reference if `elan` is also an input of this
+  # derivation: Nix records references to the derivation's own inputs, and the
+  # inner vsix derivation cannot register it either because the string is
+  # compressed inside the zip where the scanner will not find it.
+  buildInputs = [ elan ];
+
+  passthru = {
+    vsix = finalAttrs.src;
+    updateScript = nix-update-script {
+      attrPath = "vscode-extensions.leanprover.lean4.vsix";
+    };
   };
 
   meta = {
@@ -18,4 +121,4 @@ vscode-utils.buildVscodeMarketplaceExtension {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ alexstaeding ];
   };
-}
+})
diff --git a/pkgs/applications/editors/vscode/extensions/leanprover.lean4/sync-glob-version-with-lockfile.patch b/pkgs/applications/editors/vscode/extensions/leanprover.lean4/sync-glob-version-with-lockfile.patch
new file mode 100644
index 000000000000..d4d100dc0ed9
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/leanprover.lean4/sync-glob-version-with-lockfile.patch
@@ -0,0 +1,35 @@
+diff --git a/package-lock.json b/package-lock.json
+index 1f93e8db..5159d4df 100644
+--- a/package-lock.json
++++ b/package-lock.json
+@@ -11794,7 +11794,7 @@
+         },
+         "vscode-lean4": {
+             "name": "lean4",
+-            "version": "0.0.238",
++            "version": "0.0.239",
+             "license": "Apache-2.0",
+             "dependencies": {
+                 "@leanprover/infoview": "~0.13.0",
+@@ -11820,7 +11820,7 @@
+                 "@vscode/vsce": "^2.21.1",
+                 "concurrently": "^8.2.2",
+                 "copy-webpack-plugin": "^12.0.2",
+-                "glob": "^10.4.5",
++                "glob": "^11.0.1",
+                 "mocha": "^10.3.0",
+                 "ovsx": "^0.9.1",
+                 "source-map-loader": "^5.0.0",
+diff --git a/vscode-lean4/package.json b/vscode-lean4/package.json
+index 9261ebb6..8a93a8f5 100644
+--- a/vscode-lean4/package.json
++++ b/vscode-lean4/package.json
+@@ -1885,7 +1885,7 @@
+         "typescript": "^5.4.5",
+         "webpack": "^5.90.3",
+         "webpack-cli": "^5.1.4",
+-        "glob": "^10.4.5"
++        "glob": "^11.0.1"
+     },
+     "icon": "images/lean_logo.png",
+     "license": "Apache-2.0",
diff --git a/pkgs/applications/editors/vscode/extensions/leanprover.lean4/use-builtin-elan.patch b/pkgs/applications/editors/vscode/extensions/leanprover.lean4/use-builtin-elan.patch
new file mode 100644
index 000000000000..938a33d61760
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/leanprover.lean4/use-builtin-elan.patch
@@ -0,0 +1,29 @@
+diff --git a/vscode-lean4/src/extension.ts b/vscode-lean4/src/extension.ts
+index bb4d3909..2ba7369d 100644
+--- a/vscode-lean4/src/extension.ts
++++ b/vscode-lean4/src/extension.ts
+@@ -16,7 +16,7 @@ import { LeanTaskGutter } from './taskgutter'
+ import { LeanClientProvider } from './utils/clientProvider'
+ import { depInstallationLocations, DepInstaller } from './utils/depInstaller'
+ import { ElanCommandProvider } from './utils/elanCommands'
+-import { addToProcessEnvPATH } from './utils/envPath'
++import { addToProcessEnvPATH, PATH, setProcessEnvPATH } from './utils/envPath'
+ import { combine, onEventWhile, withoutReentrancy } from './utils/events'
+ import { ExtUri, extUriToCwdUri, FileUri, toExtUri } from './utils/exturi'
+ import { FullInstaller } from './utils/fullInstaller'
+@@ -118,6 +118,15 @@ async function copyModuleName(uri: Uri | undefined) {
+ 
+ function addElanPathToPATH() {
+     addToProcessEnvPATH(path.join(os.homedir(), '.elan', 'bin'))
++    // Fall back to the Elan that was built into this extension, so that Lean
++    // works out of the box without the extension having to offer to download
++    // and install Elan itself. This is appended rather than prepended so that
++    // any Lean toolchain that is already on the PATH stays in charge.
++    const builtinElanBin = '@elan@/bin'
++    const currentPATH = PATH.ofProcessEnv()
++    if (!currentPATH.includes(builtinElanBin)) {
++        setProcessEnvPATH(currentPATH.join(new PATH([builtinElanBin])))
++    }
+ }
+ 
+ /**
