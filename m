From: "Leni Aniva" <a@leni.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] concourse: split derivation into passthru
Date: Thu, 04 Sep 2025 04:55:39 +0000
Message-ID: <440052.patch.f850033d4f36@nixpkgs.nixlore.dev>
In-Reply-To: <440052@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052/commits/f850033d4f3649e67a1f73478df014c25685c6df
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/concourse/executable.nix     |  96 ++++++++++++
 pkgs/by-name/co/concourse/init.nix           |  22 +++
 pkgs/by-name/co/concourse/package.nix        | 152 +++----------------
 pkgs/by-name/co/concourse/resource-types.nix |  40 +++++
 pkgs/by-name/co/concourse/update-script.nix  |  46 ++++++
 5 files changed, 223 insertions(+), 133 deletions(-)
 create mode 100644 pkgs/by-name/co/concourse/executable.nix
 create mode 100644 pkgs/by-name/co/concourse/init.nix
 create mode 100644 pkgs/by-name/co/concourse/resource-types.nix
 create mode 100644 pkgs/by-name/co/concourse/update-script.nix

diff --git a/pkgs/by-name/co/concourse/executable.nix b/pkgs/by-name/co/concourse/executable.nix
new file mode 100644
index 000000000000..bac735a82061
--- /dev/null
+++ b/pkgs/by-name/co/concourse/executable.nix
@@ -0,0 +1,96 @@
+{
+  src,
+  version,
+  config,
+  lib,
+  pkgs,
+  stdenv,
+  nodejs,
+  yarn-berry_4,
+  elmPackages,
+  writeScript,
+  buildGo125Module,
+  withWebUI ? true,
+  ...
+}:
+let
+  yarn-berry = yarn-berry_4;
+  buildGoModule = buildGo125Module;
+
+  webui = stdenv.mkDerivation (finalAttrs: {
+    pname = "concourse-webui";
+    inherit version src;
+
+    nativeBuildInputs = [
+      nodejs
+      yarn-berry
+      yarn-berry.yarnBerryConfigHook
+    ];
+
+    env = {
+      PUPPETEER_SKIP_DOWNLOAD = "true";
+    };
+
+    missingHashes = ./missing-hashes.json;
+    offlineCache = yarn-berry.fetchYarnBerryDeps {
+      inherit (finalAttrs) src missingHashes;
+      hash = "sha256-vVfLdJSXfYlWiLXKJ0ywSnBMhpJbFrikfccbX/XJlzU=";
+    };
+
+    postConfigure = elmPackages.fetchElmDeps {
+      elmPackages = import ./elm-srcs.nix;
+      elmVersion = elmPackages.elm.version;
+      registryDat = ./registry.dat;
+    };
+
+    preBuild =
+      let
+        # NOTE the node wrapper is required because yarn 2+ always executes elm as a node script
+        elmWrapperScript = writeScript "elm-wrapper" ''
+          #!/usr/bin/env node
+
+          var child_process = require('child_process');
+          child_process.spawn('${lib.getExe elmPackages.elm}', process.argv.slice(2), { stdio: 'inherit' })
+            .on('exit', process.exit);
+        '';
+      in
+      ''
+        cp ${elmWrapperScript} node_modules/elm/bin/elm
+      '';
+
+    buildPhase = ''
+      runHook preBuild
+      yarn run build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out
+      cp -r web/public $out
+      runHook postInstall
+    '';
+  });
+in
+
+buildGoModule rec {
+  pname = "concourse-executable";
+  inherit version;
+  vendorHash = "sha256-2busKAFaQYE82XKCAx8BGOMjjs8WzqIxdpz+J45maoc=";
+  inherit src;
+
+  subPackages = [
+    "cmd/concourse"
+  ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/concourse/concourse.Version=${version}"
+  ];
+
+  preBuild = lib.optionals withWebUI ''
+    cp -r ${webui}/public web
+  '';
+
+  doCheck = false; # Tests broken
+}
diff --git a/pkgs/by-name/co/concourse/init.nix b/pkgs/by-name/co/concourse/init.nix
new file mode 100644
index 000000000000..806d19000d61
--- /dev/null
+++ b/pkgs/by-name/co/concourse/init.nix
@@ -0,0 +1,22 @@
+{
+  src,
+  version,
+  config,
+  lib,
+  pkgs,
+  stdenv,
+  glibc,
+  ...
+}:
+stdenv.mkDerivation {
+  pname = "init";
+  inherit version;
+  src = "${src}/cmd/init";
+  buildInputs = [
+    glibc.static
+  ];
+  buildPhase = ''
+    mkdir -p $out
+    gcc -O2 -static -o $out/init init.c
+  '';
+}
diff --git a/pkgs/by-name/co/concourse/package.nix b/pkgs/by-name/co/concourse/package.nix
index f88ae8deb172..8dcd36a6eaa3 100644
--- a/pkgs/by-name/co/concourse/package.nix
+++ b/pkgs/by-name/co/concourse/package.nix
@@ -1,174 +1,60 @@
 {
-  nodejs,
-  elmPackages,
-  yarn-berry_4,
-  buildGo125Module,
+  pkgs,
+  callPackage,
   fetchFromGitHub,
-  fetchzip,
   lib,
   stdenv,
-  writeScript,
-  writeShellScript,
   nix-update,
-  elm2nix,
-  nixfmt,
   nixosTests,
-  glibc,
   cni-plugins,
 }:
 
 let
   version = "7.14.1";
 
-  yarn-berry = yarn-berry_4;
-  buildGoModule = buildGo125Module;
   src = fetchFromGitHub {
     owner = "concourse";
     repo = "concourse";
     rev = "v${version}";
     hash = "sha256-Q+j41QhhibyE+a7iOgMKm2SeXhNV8ek97P014Wje9NQ=";
   };
+  executable = callPackage ./executable.nix { inherit src version; };
+  resource-types = callPackage ./resource-types.nix { inherit version; };
+  init = callPackage ./init.nix { inherit src version; };
+  updateScript = callPackage ./update-script.nix { inherit version; };
 in
 stdenv.mkDerivation rec {
   pname = "concourse";
-  meta = with lib; {
+  meta = {
     homepage = "https://concourse-ci.org";
     description = "A container-based automation system written in Go.";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       lenianiva
       lightquantum
     ];
   };
   inherit version src;
 
-  webui = stdenv.mkDerivation (finalAttrs: {
-    pname = "concourse-webui";
-    inherit version src;
-
-    nativeBuildInputs = [
-      nodejs
-      yarn-berry
-      yarn-berry.yarnBerryConfigHook
-    ];
-
-    env = {
-      PUPPETEER_SKIP_DOWNLOAD = "true";
-    };
-
-    missingHashes = ./missing-hashes.json;
-    offlineCache = yarn-berry.fetchYarnBerryDeps {
-      inherit (finalAttrs) src missingHashes;
-      hash = "sha256-vVfLdJSXfYlWiLXKJ0ywSnBMhpJbFrikfccbX/XJlzU=";
-    };
-
-    postConfigure = elmPackages.fetchElmDeps {
-      elmPackages = import ./elm-srcs.nix;
-      elmVersion = elmPackages.elm.version;
-      registryDat = ./registry.dat;
-    };
-
-    preBuild =
-      let
-        # NOTE the node wrapper is required because yarn 2+ always executes elm as a node script
-        elmWrapperScript = writeScript "elm-wrapper" ''
-          #!/usr/bin/env node
-
-          var child_process = require('child_process');
-          child_process.spawn('${lib.getExe elmPackages.elm}', process.argv.slice(2), { stdio: 'inherit' })
-            .on('exit', process.exit);
-        '';
-      in
-      ''
-        cp ${elmWrapperScript} node_modules/elm/bin/elm
-      '';
-
-    buildPhase = ''
-      runHook preBuild
-      yarn run build
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out
-      cp -r web/public $out
-      runHook postInstall
-    '';
-  });
-  executable = buildGoModule rec {
-    pname = "concourse-executable";
-    inherit version;
-    vendorHash = "sha256-2busKAFaQYE82XKCAx8BGOMjjs8WzqIxdpz+J45maoc=";
-    inherit src;
-
-    subPackages = [
-      "cmd/concourse"
-    ];
-    ldflags = [
-      "-s"
-      "-w"
-      "-X github.com/concourse/concourse.Version=${version}"
-    ];
-
-    preBuild = ''
-      cp -r ${webui}/public web
-    '';
-
-    doCheck = false; # Tests broken
-  };
-  init = stdenv.mkDerivation {
-    pname = "init";
-    inherit version;
-    src = "${src}/cmd/init";
-    buildInputs = [
-      glibc.static
-    ];
-    buildPhase = ''
-      mkdir -p $out
-      gcc -O2 -static -o $out/init init.c
-    '';
-  };
-  resource-types = stdenv.mkDerivation {
-    pname = "resource-types";
-    inherit version;
-    src = fetchzip {
-      url = "https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-linux-amd64.tgz";
-      sha256 = "0f0kblsig0d3j4swynxj16pa5iycxa92bd4pm5vzxqr3nn4w2ncl";
-    };
-    dontConfigure = true;
-    dontBuild = true;
-    installPhase = ''
-      mkdir -p $out
-      cp -r resource-types/* $out/
-    '';
-  };
   dontConfigure = true;
   dontBuild = true;
   installPhase = ''
     mkdir -p $out/bin
-    cp ${executable}/bin/concourse $out/bin/
-    cp ${cni-plugins}/bin/* $out/bin
-    cp -r ${resource-types} $out/resource-types
+    ln -s ${executable}/bin/concourse $out/bin/
+    ln -s ${cni-plugins}/bin/* $out/bin
+    ln -s ${resource-types} $out/resource-types
   '';
 
   passthru = {
-    tests = nixosTests.concourse;
-    updateScript = writeShellScript "update-concourse" ''
-      set -eu -o pipefail
+    inherit
+      executable
+      resource-types
+      init
+      updateScript
+      ;
 
-      # Update version, src and npm deps
-      ${lib.getExe nix-update} "$UPDATE_NIX_ATTR_PATH"
-
-      # Update elm deps
-      cp "$(nix-build -A "$UPDATE_NIX_ATTR_PATH".src)/web/elm/elm.json" elm.json
-      trap 'rm -rf elm.json registry.dat &> /dev/null' EXIT
-      ${lib.getExe elm2nix} convert > pkgs/by-name/co/concourse/elm-srcs.nix
-      ${lib.getExe nixfmt} pkgs/by-name/co/concourse/elm-srcs.nix
-      ${lib.getExe elm2nix} snapshot
-      cp registry.dat pkgs/by-name/co/concourse/registry.dat
-    '';
+    tests = nixosTests.concourse;
   };
 
 }
diff --git a/pkgs/by-name/co/concourse/resource-types.nix b/pkgs/by-name/co/concourse/resource-types.nix
new file mode 100644
index 000000000000..d67a81a3ed14
--- /dev/null
+++ b/pkgs/by-name/co/concourse/resource-types.nix
@@ -0,0 +1,40 @@
+{
+  version,
+  config,
+  lib,
+  pkgs,
+  fetchzip,
+  stdenv,
+  ...
+}:
+stdenv.mkDerivation {
+  pname = "resource-types";
+  inherit version;
+  src =
+    fetchzip
+      {
+        aarch64-linux = {
+          url = "https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-linux-arm64.tgz";
+          hash = "sha256-BPCg3ZCvtUtuJ1JBXMaozwkjWF0ZoJbV6GMzPWVYqN8=";
+        };
+        x86_64-linux = {
+          url = "https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-linux-amd64.tgz";
+          hash = "sha256-lFnBibUj4/53qZe0JZLqzMeirgmyW881kaOBFzVdEzg=";
+        };
+        x86_64-darwin = {
+          url = "https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-darwin-amd64.tgz";
+          hash = "sha256-x03ALo0wA6jiUtdkktLsnUZIUk1VBJGkhUMLXhvNnlY=";
+        };
+        aarch64-darwin = {
+          url = "https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-darwin-arm64.tgz";
+          hash = "sha256-IxhgePX9nqVhR24kkVtWECpyiR3UBMJLWNiAzAN4xnU=";
+        };
+      }
+      .${stdenv.hostPlatform.system};
+  dontConfigure = true;
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p $out
+    mv resource-types/* $out/
+  '';
+}
diff --git a/pkgs/by-name/co/concourse/update-script.nix b/pkgs/by-name/co/concourse/update-script.nix
new file mode 100644
index 000000000000..f54091b042ba
--- /dev/null
+++ b/pkgs/by-name/co/concourse/update-script.nix
@@ -0,0 +1,46 @@
+{
+  version,
+  config,
+  lib,
+  pkgs,
+  nix-update,
+  elm2nix,
+  nixfmt,
+  writeShellScript,
+  jq,
+  ...
+}:
+
+writeShellScript "update-concourse" ''
+  set -eu -o pipefail
+
+  declare -A targets=(
+    [x86_64-linux]=https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-linux-amd64.tgz
+    [aarch64-linux]=https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-linux-arm64.tgz
+    [x86_64-darwin]=https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-darwin-amd64.tgz
+    [aarch64-darwin]=https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-darwin-arm64.tgz
+  )
+
+  printf "version-map = {\n"
+  for target in "''${!targets[@]}"; do
+    url=''${targets[$target]}
+    prefetch=$(nix --extra-experimental-features nix-command store prefetch-file --unpack --json --hash-type sha256 $url)
+    hash=$(${jq}/bin/jq -r '.hash' <<< "$prefetch")
+    printf "  $target = {\n"
+    printf "    url = \"$url\";\n"
+    printf "    hash = \"$hash\";\n"
+    printf "  };\n"
+  done
+  printf "};\n"
+
+  # Update version, src and npm deps
+  ${lib.getExe nix-update} "$UPDATE_NIX_ATTR_PATH"
+
+  # Update elm deps
+  cp "$(nix-build -A "$UPDATE_NIX_ATTR_PATH".src)/web/elm/elm.json" elm.json
+  trap 'rm -rf elm.json registry.dat &> /dev/null' EXIT
+  ${lib.getExe elm2nix} convert > pkgs/by-name/co/concourse/elm-srcs.nix
+  ${lib.getExe nixfmt} pkgs/by-name/co/concourse/elm-srcs.nix
+  ${lib.getExe elm2nix} snapshot
+  cp registry.dat pkgs/by-name/co/concourse/registry.dat
+''
