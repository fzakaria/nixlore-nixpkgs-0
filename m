From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] doc: Document wrapElectronHook
Date: Fri, 06 Feb 2026 18:01:39 +0000
Message-ID: <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711/commits/c046c0c630cfe0676fc02448a6ce44257277f76f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/electron-wrap.section.md | 166 +++++++++++++++++++++++++++++
 doc/hooks/index.md                 |   1 +
 doc/redirects.json                 |  30 ++++++
 3 files changed, 197 insertions(+)
 create mode 100644 doc/hooks/electron-wrap.section.md

diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
new file mode 100644
index 000000000000..7daa60069613
--- /dev/null
+++ b/doc/hooks/electron-wrap.section.md
@@ -0,0 +1,166 @@
+# electron.wrapElectronHook {#electron-wrap-hook}
+
+Hook for wrapping Electron-based packages.
+
+## Examples {#electron-wrap-hook-example}
+
+:::{.example #electron-wrap-hook-example-snippet}
+
+# Using `wrapElectronHook`
+
+This hook is only for Linux hosts.
+
+Note that how Electron packages are built can vary widely between packages.
+
+```nix
+{
+  stdenv,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm,
+  electron,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "electron-project";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "JaneElectron";
+    repo = "ElectronProject";
+    tag = finalAttrs.version;
+    hash = "...";
+  };
+
+  npmDeps = null;
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 3;
+    hash = "...";
+  };
+
+  npmConfigHook = pnpmConfigHook;
+
+  # Must be in buildInputs since the Electron is the
+  # Electron running on the host machine
+  buildInputs = [
+    electron.wrapElectronHook
+  ];
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+  };
+
+  postBuild = ''
+    cp -r ${electron.dist} electron-dist
+    chmod -R u+w electron-dist
+
+    npm_config_nodedir=${electron.headers} \
+    npm exec electron-builder -- \
+      --config electron-builder.json \
+      --dir \
+      -c.electronDist=electron-dist
+      -c.electronVersion=${electron.version}
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share"
+
+    cp -r dist/resources $out/share/electron-program
+
+    runHook postInstall
+  '';
+
+  meta = {
+    mainProgram = "electronProject";
+    description = "electron project";
+  };
+})
+```
+:::
+
+## Variables controlling `wrapElectronHook` {#electron-wrap-hook-variables}
+
+### `wrapElectronHook` Exclusive Variables {#electron-wrap-hook-exclusive-variables}
+
+#### `wrapElectronPath` {#electron-wrap-hook-path}
+
+Controls the path that is wrapped by Electron.
+Most often this is a `*.asar` archive that is automatically found by the hook.
+But in some cases this will need to be manually provided:
+
+1. If there are multiple `*.asar` archives in one package
+2. If a `*.asar` archive was not generated
+
+Archives are not always generated, often in cases when `asar=false` is passed to `electron-builder` (if used),
+or if `electron-pacakger` is used and `asar=true` is not passed. In that case the path that is wrapped will be
+a directory, not an archive file.
+
+#### `electronWrapperName` {#electron-wrap-hook-name}
+
+Controls the name of the wrapper program.
+This will be output to `{!outputBin}/bin/$name`, which is either `$bin` or `$out` in that order of precedence.
+Often does not need to be set, and `meta.mainProgram` should be set instead.
+
+Only set this if the Electron program is not the *main* program of the package, as by default it reads the value set in
+`meta.mainProgram`.
+
+#### `electronWrapperArgs` {#electron-wrap-hook-args}
+
+Controls the arguments to `makeWrapper`.
+
+Default flags:
+- The `*.asar` file to wrap
+- `--set-default ELECTRON_FORCE_IS_PACKAGED 1`
+
+If for example this Electron program requires arguments from other toolkits, those flags can be appended like so:
+
+```nix
+{
+  #...
+  dontWrapGApps = true;
+  preInstall = ''
+    electronWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+  #...
+}
+```
+#### `dontWrapElectron` {#electron-wrap-hook-dont}
+
+Control whether the hook is ran or not. Defaults to `false`.
+
+If set to false, the hook will not do any detection.
+This is useful for manually wrapping paths using the wrapper manually.
+
+The wrapper as two required arguments, and then optional arguments.
+
+1. The path to wrap, generally a `*.asar` file
+2. The path to place the wrapper.
+3. All other argument will be appended to the `makeWrapper` call.
+
+```nix
+{
+  dontWrapElectron = true;
+  postInstall = ''
+    mkdir -p "$out/bin"
+    wrapElectron "$out/share/myApp/app.asar" "$out/bin/myApp" --set SOME_ENV 1
+  '';
+}
+```
+
+#### `wrapElectronForcePackaged` {#electron-wrap-hook-is-packaged}
+
+Controls whether the Electron package is told it is in a production package.
+This variable is defaulted to `true`, so if the attribute is not set, it is assumed that
+the app is told to run in production mode.
+
+If the app breaks under these conditions, it can be disabled by setting this attribute to false.
+
+```nix
+{
+  wrapElectronForcePackaged = false;
+}
+```
diff --git a/doc/hooks/index.md b/doc/hooks/index.md
index bac8306ff10e..bcb7b7518c59 100644
--- a/doc/hooks/index.md
+++ b/doc/hooks/index.md
@@ -15,6 +15,7 @@ breakpoint.section.md
 cernlib.section.md
 cmake.section.md
 desktop-file-utils.section.md
+electron-wrap.section.md
 gdk-pixbuf.section.md
 ghc.section.md
 gnome.section.md
diff --git a/doc/redirects.json b/doc/redirects.json
index 646b12a5a077..b943739116e4 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -102,6 +102,36 @@
   "cuda-writing-tests": [
     "index.html#cuda-writing-tests"
   ],
+  "electron-wrap-hook": [
+    "index.html#electron-wrap-hook"
+  ],
+  "electron-wrap-hook-args": [
+    "index.html#electron-wrap-hook-args"
+  ],
+  "electron-wrap-hook-dont": [
+    "index.html#electron-wrap-hook-dont"
+  ],
+  "electron-wrap-hook-path": [
+    "index.html#electron-wrap-hook-path"
+  ],
+  "electron-wrap-hook-example": [
+    "index.html#electron-wrap-hook-example"
+  ],
+  "electron-wrap-hook-example-snippet": [
+    "index.html#electron-wrap-hook-example-snippet"
+  ],
+  "electron-wrap-hook-exclusive-variables": [
+    "index.html#electron-wrap-hook-exclusive-variables"
+  ],
+  "electron-wrap-hook-name": [
+    "index.html#electron-wrap-hook-name"
+  ],
+  "electron-wrap-hook-variables": [
+    "index.html#electron-wrap-hook-variables"
+  ],
+  "electron-wrap-hook-is-packaged": [
+    "index.html#electron-wrap-hook-is-packaged"
+  ],
   "ex-build-helpers-extendMkDerivation": [
     "index.html#ex-build-helpers-extendMkDerivation"
   ],
