From: "Baitinq" <manuelpalenzuelamerino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bun: add baseline release
Date: Tue, 09 Sep 2025 22:03:05 +0000
Message-ID: <441599.patch.721b6f0bc4e3@nixpkgs.nixlore.dev>
In-Reply-To: <441599@nixpkgs.nixlore.dev>
References: <441599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441599/commits/721b6f0bc4e3f03f8f926a5fde78320b3ba076ed
X-GitHub-Login: Baitinq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revival of #313760. We add a new `bunBaseline` package which works on
older CPUs which don't have support for AVX instructions.

This fixes #298612.
---
 pkgs/by-name/bu/bun/bun.nix     | 143 ++++++++++++++++++++++++++
 pkgs/by-name/bu/bun/package.nix | 174 ++++++--------------------------
 pkgs/top-level/all-packages.nix |   2 +
 3 files changed, 175 insertions(+), 144 deletions(-)
 create mode 100644 pkgs/by-name/bu/bun/bun.nix

diff --git a/pkgs/by-name/bu/bun/bun.nix b/pkgs/by-name/bu/bun/bun.nix
new file mode 100644
index 000000000000..adb302e8ab52
--- /dev/null
+++ b/pkgs/by-name/bu/bun/bun.nix
@@ -0,0 +1,143 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  autoPatchelfHook,
+  unzip,
+  installShellFiles,
+  makeWrapper,
+  openssl,
+  writeShellScript,
+  curl,
+  jq,
+  common-updater-scripts,
+  cctools,
+  darwin,
+  rcodesign,
+}:
+
+{
+  sources,
+  version,
+  baseline ? null,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  inherit version;
+  pname = "bun";
+
+  src =
+    passthru.sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+
+  sourceRoot =
+    {
+      aarch64-darwin = "bun-darwin-aarch64";
+      x86_64-darwin = "bun-darwin-x64-baseline";
+    }
+    .${stdenvNoCC.hostPlatform.system} or null;
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    unzip
+    installShellFiles
+    makeWrapper
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [ autoPatchelfHook ];
+  buildInputs = [ openssl ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm 755 ./bun $out/bin/bun
+    ln -s $out/bin/bun $out/bin/bunx
+
+    runHook postInstall
+  '';
+
+  postPhases = [ "postPatchelf" ];
+  postPatchelf =
+    lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
+      '${lib.getExe' cctools "${cctools.targetPrefix}install_name_tool"}' $out/bin/bun \
+        -change /usr/lib/libicucore.A.dylib '${lib.getLib darwin.ICU}/lib/libicucore.A.dylib'
+      '${lib.getExe rcodesign}' sign --code-signature-flags linker-signed $out/bin/bun
+    ''
+    # We currently cannot generate completions for x86_64-darwin because bun requires avx support to run, which is:
+    # 1. Not currently supported by the version of Rosetta on our aarch64 builders
+    # 2. Is not correctly detected even on macOS 15+, where it is available through Rosetta
+    #
+    # The baseline builds are no longer an option because they too now require avx support.
+    +
+      lib.optionalString
+        (
+          stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform
+          && !(stdenvNoCC.hostPlatform.isDarwin && stdenvNoCC.hostPlatform.isx86_64)
+        )
+        ''
+          completions_dir=$(mktemp -d)
+
+          SHELL="bash" $out/bin/bun completions $completions_dir
+          SHELL="zsh" $out/bin/bun completions $completions_dir
+          SHELL="fish" $out/bin/bun completions $completions_dir
+
+          installShellCompletion --name bun \
+            --bash $completions_dir/bun.completion.bash \
+            --zsh $completions_dir/_bun \
+            --fish $completions_dir/bun.fish
+        '';
+
+  passthru = {
+    inherit sources;
+    inherit baseline;
+    updateScript = writeShellScript "update-bun" ''
+      set -o errexit
+      export PATH="${
+        lib.makeBinPath [
+          curl
+          jq
+          common-updater-scripts
+        ]
+      }"
+      NEW_VERSION=$(curl --silent https://api.github.com/repos/oven-sh/bun/releases/latest | jq '.tag_name | ltrimstr("bun-v")' --raw-output)
+      if [[ "${version}" = "$NEW_VERSION" ]]; then
+          echo "The new version same as the old version."
+          exit 0
+      fi
+      for platform in ${lib.escapeShellArgs meta.platforms}; do
+        update-source-version "bun" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
+      done
+    '';
+  };
+  meta = {
+    homepage = "https://bun.sh";
+    changelog = "https://bun.sh/blog/bun-v${version}";
+    description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    longDescription = ''
+      All in one fast & easy-to-use tool. Instead of 1,000 node_modules for development, you only need bun.
+    '';
+    license = with lib.licenses; [
+      mit # bun core
+      lgpl21Only # javascriptcore and webkit
+    ];
+    mainProgram = "bun";
+    maintainers = with lib.maintainers; [
+      DAlperin
+      jk
+      thilobillerbeck
+      cdmistman
+      coffeeispower
+      diogomdp
+    ];
+    platforms = builtins.attrNames passthru.sources;
+    # Broken for Musl at 2024-01-13, tracking issue:
+    # https://github.com/NixOS/nixpkgs/issues/280716
+    broken = stdenvNoCC.hostPlatform.isMusl;
+
+    # Hangs when run via Rosetta 2 on Apple Silicon
+    hydraPlatforms = lib.lists.remove "x86_64-darwin" lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
index c2b711408f2b..4a43c7ed76a7 100644
--- a/pkgs/by-name/bu/bun/package.nix
+++ b/pkgs/by-name/bu/bun/package.nix
@@ -1,153 +1,39 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  autoPatchelfHook,
-  unzip,
-  installShellFiles,
-  makeWrapper,
-  openssl,
-  writeShellScript,
-  curl,
-  jq,
-  common-updater-scripts,
-  cctools,
-  darwin,
-  rcodesign,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  version = "1.2.22";
-  pname = "bun";
-
-  src =
-    passthru.sources.${stdenvNoCC.hostPlatform.system}
-      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
-
-  sourceRoot =
-    {
-      aarch64-darwin = "bun-darwin-aarch64";
-      x86_64-darwin = "bun-darwin-x64-baseline";
-    }
-    .${stdenvNoCC.hostPlatform.system} or null;
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    unzip
-    installShellFiles
-    makeWrapper
-  ]
-  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [ autoPatchelfHook ];
-  buildInputs = [ openssl ];
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm 755 ./bun $out/bin/bun
-    ln -s $out/bin/bun $out/bin/bunx
-
-    runHook postInstall
-  '';
-
-  postPhases = [ "postPatchelf" ];
-  postPatchelf =
-    lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
-      '${lib.getExe' cctools "${cctools.targetPrefix}install_name_tool"}' $out/bin/bun \
-        -change /usr/lib/libicucore.A.dylib '${lib.getLib darwin.ICU}/lib/libicucore.A.dylib'
-      '${lib.getExe rcodesign}' sign --code-signature-flags linker-signed $out/bin/bun
-    ''
-    # We currently cannot generate completions for x86_64-darwin because bun requires avx support to run, which is:
-    # 1. Not currently supported by the version of Rosetta on our aarch64 builders
-    # 2. Is not correctly detected even on macOS 15+, where it is available through Rosetta
-    #
-    # The baseline builds are no longer an option because they too now require avx support.
-    +
-      lib.optionalString
-        (
-          stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform
-          && !(stdenvNoCC.hostPlatform.isDarwin && stdenvNoCC.hostPlatform.isx86_64)
-        )
-        ''
-          completions_dir=$(mktemp -d)
-
-          SHELL="bash" $out/bin/bun completions $completions_dir
-          SHELL="zsh" $out/bin/bun completions $completions_dir
-          SHELL="fish" $out/bin/bun completions $completions_dir
-
-          installShellCompletion --name bun \
-            --bash $completions_dir/bun.completion.bash \
-            --zsh $completions_dir/_bun \
-            --fish $completions_dir/bun.fish
-        '';
-
-  passthru = {
+{ callPackage, fetchurl }:
+
+let
+  buildBun = callPackage ./bun.nix { };
+in
+buildBun rec {
+  version = "1.2.21";
+  sources = {
+    "aarch64-darwin" = fetchurl {
+      url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-darwin-aarch64.zip";
+      hash = "sha256-/YhmMLoVxIQjatXz8islXSh8Pu+NO8JvyAmFEDXATOw=";
+    };
+    "aarch64-linux" = fetchurl {
+      url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-aarch64.zip";
+      hash = "sha256-DkyeVIdqFg6RgSrjxi02z71o8g4VjLcy9joNa3WUKHs=";
+    };
+    "x86_64-darwin" = fetchurl {
+      url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-darwin-x64-baseline.zip";
+      hash = "sha256-Qm1N3h5Rg0aNMf+G7RPAjW8p7wlcia5QtfX1IP3u2RY=";
+    };
+    "x86_64-linux" = fetchurl {
+      url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-x64.zip";
+      hash = "sha256-WU9FTVHOVxmdQyDIXL1JW+nAVO8XquvKXmyQir/aYXk=";
+    };
+  };
+  baseline = buildBun {
+    inherit version;
     sources = {
-      "aarch64-darwin" = fetchurl {
-        url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-darwin-aarch64.zip";
-        hash = "sha256-64x+CcvqVyQUoKNnhI4ay/BSlKlGpZRAWgFLH7Oz/HY=";
-      };
-      "aarch64-linux" = fetchurl {
-        url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-aarch64.zip";
-        hash = "sha256-qXxof7XlTeTi+whpp6yaLZw691rBguK2gTjB3Y+YExs=";
-      };
       "x86_64-darwin" = fetchurl {
         url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-darwin-x64-baseline.zip";
-        hash = "sha256-58GgthtkZsbaKnJbPFGGT6BQomLSSJ8aEJ8nNkx0MnI=";
+        hash = "sha256-Qm1N3h5Rg0aNMf+G7RPAjW8p7wlcia5QtfX1IP3u2RY=";
       };
       "x86_64-linux" = fetchurl {
-        url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-x64.zip";
-        hash = "sha256-TERq8aAde0Dh4RuuvDUvmyv9Eoh+Ubl907WYec7idDo=";
+        url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-x64-baseline.zip";
+        hash = "sha256-t79LU6V8jcPRWJIizgoq+QIQ9yDSqKeVEqPmAbeTWQo=";
       };
     };
-    updateScript = writeShellScript "update-bun" ''
-      set -o errexit
-      export PATH="${
-        lib.makeBinPath [
-          curl
-          jq
-          common-updater-scripts
-        ]
-      }"
-      NEW_VERSION=$(curl --silent https://api.github.com/repos/oven-sh/bun/releases/latest | jq '.tag_name | ltrimstr("bun-v")' --raw-output)
-      if [[ "${version}" = "$NEW_VERSION" ]]; then
-          echo "The new version same as the old version."
-          exit 0
-      fi
-      for platform in ${lib.escapeShellArgs meta.platforms}; do
-        update-source-version "bun" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
-      done
-    '';
-  };
-  meta = {
-    homepage = "https://bun.sh";
-    changelog = "https://bun.sh/blog/bun-v${version}";
-    description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    longDescription = ''
-      All in one fast & easy-to-use tool. Instead of 1,000 node_modules for development, you only need bun.
-    '';
-    license = with lib.licenses; [
-      mit # bun core
-      lgpl21Only # javascriptcore and webkit
-    ];
-    mainProgram = "bun";
-    maintainers = with lib.maintainers; [
-      DAlperin
-      jk
-      thilobillerbeck
-      cdmistman
-      coffeeispower
-      diogomdp
-    ];
-    platforms = builtins.attrNames passthru.sources;
-    # Broken for Musl at 2024-01-13, tracking issue:
-    # https://github.com/NixOS/nixpkgs/issues/280716
-    broken = stdenvNoCC.hostPlatform.isMusl;
-
-    # Hangs when run via Rosetta 2 on Apple Silicon
-    hydraPlatforms = lib.lists.remove "x86_64-darwin" lib.platforms.all;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 50c4219f2dfa..fb4de29e0339 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -316,6 +316,8 @@ with pkgs;
   buildFHSEnvChroot = callPackage ../build-support/build-fhsenv-chroot { }; # Deprecated; use buildFHSEnv/buildFHSEnvBubblewrap
   buildFHSEnvBubblewrap = callPackage ../build-support/build-fhsenv-bubblewrap { };
 
+  bunBaseline = pkgs.bun.passthru.baseline;
+
   cameractrls-gtk4 = cameractrls.override { withGtk = 4; };
 
   cameractrls-gtk3 = cameractrls.override { withGtk = 3; };
