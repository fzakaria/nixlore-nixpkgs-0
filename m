From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meson: add fetchSubprojects and subprojectsHook
Date: Mon, 28 Sep 2026 13:17:32 +0000
Message-ID: <567872.patch.404ea5ebdef3@nixpkgs.nixlore.dev>
In-Reply-To: <567872@nixpkgs.nixlore.dev>
References: <567872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567872/commits/404ea5ebdef385cfdda3a0ba3ab0746a2f8059df
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/meson.section.md                  | 39 +++++++++++++++++++++
 doc/redirects.json                          | 15 ++++++++
 pkgs/by-name/me/meson/fetch-subprojects.nix | 35 ++++++++++++++++++
 pkgs/by-name/me/meson/package.nix           | 10 ++++++
 pkgs/by-name/me/meson/subprojects-hook.sh   | 13 +++++++
 pkgs/by-name/me/meson/tests.nix             | 18 ++++++++++
 6 files changed, 130 insertions(+)
 create mode 100644 pkgs/by-name/me/meson/fetch-subprojects.nix
 create mode 100644 pkgs/by-name/me/meson/subprojects-hook.sh
 create mode 100644 pkgs/by-name/me/meson/tests.nix

diff --git a/doc/hooks/meson.section.md b/doc/hooks/meson.section.md
index 86c751475c6d..cfe9963af002 100644
--- a/doc/hooks/meson.section.md
+++ b/doc/hooks/meson.section.md
@@ -92,3 +92,42 @@ Meson setup hook.
 - `prefixKey`
 - `enableParallelBuilding`
 - `enableParallelChecking`
+
+## Subprojects {#meson-subprojects}
+
+`meson.fetchSubprojects` and `meson.subprojectsHook` can be used to build
+projects with [subprojects](https://mesonbuild.com/Subprojects.html#). The
+fetcher downloads all subprojects configured by the project, while the hook
+places them in the correct directory after `unpackPhase`.
+
+### Example {#meson-subprojects-example}
+
+```nix
+stdenv.mkDerivation (finalAttrs: {
+  # ...
+
+  nativeBuildInputs = [
+    meson
+    meson.subprojectsHook
+  ];
+
+  mesonSubprojects = meson.fetchSubprojects {
+    inherit (finalAttrs) pname version src;
+    hash = "...";
+  };
+
+  # ...
+})
+```
+
+### Variables controlling `meson.subprojectsHook` {#meson-subprojects-variables}
+
+#### `mesonSubprojects` {#meson-subprojects-variable}
+
+Path to a populated subprojects directory. This is usually the output of
+`meson.fetchSubprojects`.
+
+#### `mesonSubprojectsPath` {#meson-subprojects-path}
+
+Path to where the subprojects directory is located within the source. Defaults to
+`$sourceRoot/subprojects`.
diff --git a/doc/redirects.json b/doc/redirects.json
index c247c05dcd9b..71ac4ae72240 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -254,6 +254,21 @@
   "major-ghc-deprecation": [
     "index.html#major-ghc-deprecation"
   ],
+  "meson-subprojects": [
+    "index.html#meson-subprojects"
+  ],
+  "meson-subprojects-example": [
+    "index.html#meson-subprojects-example"
+  ],
+  "meson-subprojects-path": [
+    "index.html#meson-subprojects-path"
+  ],
+  "meson-subprojects-variable": [
+    "index.html#meson-subprojects-variable"
+  ],
+  "meson-subprojects-variables": [
+    "index.html#meson-subprojects-variables"
+  ],
   "minor-ghc-deprecation": [
     "index.html#minor-ghc-deprecation"
   ],
diff --git a/pkgs/by-name/me/meson/fetch-subprojects.nix b/pkgs/by-name/me/meson/fetch-subprojects.nix
new file mode 100644
index 000000000000..e07368b4c8c9
--- /dev/null
+++ b/pkgs/by-name/me/meson/fetch-subprojects.nix
@@ -0,0 +1,35 @@
+{
+  runCommand,
+  meson,
+  git,
+  lib,
+}:
+{
+  pname,
+  version,
+  name ? "${pname}-${version}",
+  hash ? lib.fakeHash,
+  src,
+}:
+runCommand "${name}-subprojects"
+  {
+    inherit src;
+
+    outputHashAlgo = if hash == "" then "sha256" else null;
+    outputHashMode = "recursive";
+    outputHash = hash;
+
+    nativeBuildInputs = [
+      meson
+      git
+    ];
+  }
+  ''
+    runHook unpackPhase
+    cd $sourceRoot
+    meson subprojects download
+    cp -r subprojects $out
+    cd $out
+    # contains nix store references
+    rm -rf **/.git
+  ''
diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index edd39a451200..5a0212cbae9d 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -12,6 +12,8 @@
   replaceVars,
   writeShellScriptBin,
   zlib,
+  callPackage,
+  makeSetupHook,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -176,6 +178,14 @@ python3.pkgs.buildPythonApplication rec {
   setupHook = ./setup-hook.sh;
   env.hostPlatform = stdenv.targetPlatform.system;
 
+  passthru = {
+    fetchSubprojects = callPackage ./fetch-subprojects.nix { };
+    subprojectsHook = makeSetupHook {
+      name = "meson-subprojects-hook";
+    } ./subprojects-hook.sh;
+    tests = callPackage ./tests.nix { };
+  };
+
   meta = {
     homepage = "https://mesonbuild.com";
     description = "Open source, fast and friendly build system made in Python";
diff --git a/pkgs/by-name/me/meson/subprojects-hook.sh b/pkgs/by-name/me/meson/subprojects-hook.sh
new file mode 100644
index 000000000000..ae36d5b10d9a
--- /dev/null
+++ b/pkgs/by-name/me/meson/subprojects-hook.sh
@@ -0,0 +1,13 @@
+# shellcheck disable=SC2154
+mesonSubprojectsHook() {
+  if [ -z "${mesonSubprojects-}" ]; then
+    echo "ERROR: \$mesonSubprojects is not set."
+    exit 1
+  fi
+
+  local subprojectsPath="${mesonSubprojectsPath-$sourceRoot/subprojects}"
+  rm -r "$subprojectsPath"
+  cp -R --no-preserve=mode,ownership "$mesonSubprojects" "$subprojectsPath"
+}
+
+postUnpackHooks+=(mesonSubprojectsHook)
diff --git a/pkgs/by-name/me/meson/tests.nix b/pkgs/by-name/me/meson/tests.nix
new file mode 100644
index 000000000000..c97435a85d87
--- /dev/null
+++ b/pkgs/by-name/me/meson/tests.nix
@@ -0,0 +1,18 @@
+{
+  meson,
+  testers,
+  fetchFromGitHub,
+}:
+{
+  fetch-subprojects = testers.invalidateFetcherByDrvHash meson.fetchSubprojects rec {
+    pname = "mesonlsp";
+    version = "5.0.4";
+    src = fetchFromGitHub {
+      owner = "JCWasmx86";
+      repo = "mesonlsp";
+      tag = "v${version}";
+      hash = "sha256-j8J/IREXYwH6KP9KlUTAfLpNN3n7yJSxoh8fqcvQ2P8=";
+    };
+    hash = "sha256-/pTj6EfMwv1MM87VW8ABNNn0g8LZX/LVlQS/sDyAk+0=";
+  };
+}
