From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aws-cdk-cli: init at 2.1100.1
Date: Tue, 23 Dec 2025 19:27:23 +0000
Message-ID: <473650.patch.4d214d0e6edd@nixpkgs.nixlore.dev>
In-Reply-To: <473650@nixpkgs.nixlore.dev>
References: <473650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473650/commits/4d214d0e6edd49627a13701a4cb17e0a65ae0aad
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Tomodachi94 <tomodachi94@protonmail.com>
---
 pkgs/by-name/aw/aws-cdk-cli/package.nix | 121 ++++++++++++++++++++++++
 1 file changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/aw/aws-cdk-cli/package.nix

diff --git a/pkgs/by-name/aw/aws-cdk-cli/package.nix b/pkgs/by-name/aw/aws-cdk-cli/package.nix
new file mode 100644
index 000000000000..2af3ec060406
--- /dev/null
+++ b/pkgs/by-name/aw/aws-cdk-cli/package.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  nodejs,
+  yarnBuildHook,
+  yarnConfigHook,
+  yarnInstallHook,
+  diffutils,
+  zip,
+  jq,
+  unzip,
+  testers,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "aws-cdk-cli";
+  version = "2.1100.1";
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "aws-cdk-cli";
+    tag = "cdk@v${finalAttrs.version}";
+    hash = "sha256-GIW6y2njqZExAiegDXNWUQB0HzNvXlg02L9DBo4oQnI=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-oUsH7ccuHFgZw9cnwhIq/mbEgNdJJv9GzBh6HsJT+kU=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    yarnInstallHook
+    nodejs
+    zip
+    jq
+    # tests
+    diffutils
+    unzip
+  ];
+
+  env = {
+    NX_DISABLE_REMOTE_CACHE = "true";
+    NX_TASKS_RUNNER_DYNAMIC_OUTPUT = "false";
+    NX_VERBOSE_LOGGING = "true";
+    # Needed to properly embed version info
+    CODEBUILD_RESOLVED_SOURCE_VERSION = finalAttrs.version;
+  };
+
+  # Regular "build" is very heavy and does things we don't need.
+  yarnBuildScript = "compile";
+
+  postPatch =
+    let
+      cliVersionJson = builtins.toJSON {
+        inherit (finalAttrs) version;
+      };
+    in
+    ''
+      echo '${cliVersionJson}' > packages/@aws-cdk/cloud-assembly-schema/cli-version.json
+    '';
+
+  preBuild = ''
+    export NX_PARALLEL="$NIX_BUILD_CORES"
+    pushd packages/@aws-cdk/integ-runner
+    patchShebangs build-tools/generate.sh
+    build-tools/generate.sh
+    popd
+    pushd packages/aws-cdk
+    patchShebangs generate.sh
+    ./generate.sh
+    popd
+  '';
+
+  postInstall = ''
+    # Manually bundle non-bundled dependencies
+    cp -r packages/@aws-cdk/cloud-assembly-schema/node_modules/jsonschema $out/lib/node_modules/aws-cdk-cli/node_modules/jsonschema
+    cp -r packages/aws-cdk/node_modules/decamelize $out/lib/node_modules/aws-cdk-cli/node_modules/decamelize
+
+    patchShebangs "$out/lib/node_modules/aws-cdk-cli/node_modules/aws-cdk/bin"
+    ln -s "$out/lib/node_modules/aws-cdk-cli/node_modules/aws-cdk/bin" "$out/bin"
+    # Delete broken symlinks
+    find "$out/lib/node_modules" -xtype l -delete
+
+    # Fix version
+    pushd $out/lib/node_modules/aws-cdk-cli/packages/aws-cdk
+    mv package.json package.json.bak
+    jq '.version = "${finalAttrs.version}"' < package.json.bak > package.json
+    rm package.json.bak
+    mv build-info.json bi.json
+    jq '.commit = "nixpkgs"' < bi.json > build-info.json
+    rm bi.json
+    popd
+  '';
+
+  # Fixup takes an absurdly long time, so disable it
+  dontFixup = true;
+
+  passthru = {
+    tests.version = testers.testVersion { package = finalAttrs.package; };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "cdk@v(.*)"
+      ];
+    };
+  };
+
+  meta = {
+    description = "AWS CDK Toolkit";
+    homepage = "https://docs.aws.amazon.com/cdk/v2/guide/cli.html";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    mainProgram = "cdk";
+    platforms = lib.platforms.all;
+  };
+})
