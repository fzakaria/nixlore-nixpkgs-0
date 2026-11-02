From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terraform: refactor, use `finalAttrs` pattern
Date: Mon, 02 Nov 2026 13:36:21 +0000
Message-ID: <582235.patch.d34e9eb198b4@nixpkgs.nixlore.dev>
In-Reply-To: <582235@nixpkgs.nixlore.dev>
References: <582235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582235/commits/d34e9eb198b48d4e66dbc0261538f992529a8503
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform/package.nix | 332 ++++++++++++--------------
 1 file changed, 150 insertions(+), 182 deletions(-)

diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
index 00d4d93b6e93..edc3f706af1c 100644
--- a/pkgs/by-name/te/terraform/package.nix
+++ b/pkgs/by-name/te/terraform/package.nix
@@ -5,203 +5,171 @@
   fetchFromGitHub,
   makeWrapper,
   runCommand,
-  runtimeShell,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
   writeText,
   terraform-providers,
   installShellFiles,
 }:
 
-let
-  package = buildGo127Module rec {
-    pname = "terraform";
-    version = "1.17.1";
+buildGo127Module (finalAttrs: {
+  pname = "terraform";
+  version = "1.17.1";
+  __darwinAllowLocalNetworking = true;
 
-    src = fetchFromGitHub {
-      owner = "hashicorp";
-      repo = "terraform";
-      rev = "v${version}";
-      hash = "sha256-/eQWz7J+u7Jt49difHhKqgC60jfLKNFZq25SMKJ16sk=";
-    };
-
-    proxyVendor = true; # darwin/linux hash mismatch
-    vendorHash = "sha256-FkhDbT6wFmWXARMRGkZDR042/m3fkP9T4ZRzQy5oWRE=";
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "terraform";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/eQWz7J+u7Jt49difHhKqgC60jfLKNFZq25SMKJ16sk=";
+  };
 
-    patches = [
-      ./provider-path-0_15.patch
-      # speakeasy hardcodes /bin/stty https://github.com/bgentry/speakeasy/issues/22
-      # can't use substituteInPlace for the path in goModules when using proxyVendor so update dependency instead
-      ./stty.patch
-    ];
+  patches = [
+    ./provider-path-0_15.patch
+    # speakeasy hardcodes /bin/stty https://github.com/bgentry/speakeasy/issues/22
+    # can't use substituteInPlace for the path in goModules when using proxyVendor so update dependency instead
+    ./stty.patch
+  ];
 
-    # Set CGO_ENABLED based on platform:
-    # - Linux: CGO_ENABLED=0 for static linking (avoids LTO plugin issues)
-    # - Darwin: CGO_ENABLED=1 to avoid DNS resolution issues
-    # See: https://github.com/hashicorp/terraform/blob/main/BUILDING.md
-    env.CGO_ENABLED = if stdenv.hostPlatform.isDarwin then "1" else "0";
+  postPatch = ''
+    # Between go 1.23 and 1.24 the following GODEBUG setting was removed, and a new
+    # similar one was added.
+    # https://github.com/golang/go/issues/72111
+    # The setting is configured upstream due to the following timeouts caused by
+    # the TLS handshake using post-quantum crypto with servers that don't support it
+    # https://tldr.fail/
+    substituteInPlace go.mod \
+      --replace-quiet 'godebug tlskyber=0' 'godebug tlsmlkem=0'
+  '';
+
+  subPackages = [ "." ];
+  proxyVendor = true; # darwin/linux hash mismatch
+  vendorHash = "sha256-FkhDbT6wFmWXARMRGkZDR042/m3fkP9T4ZRzQy5oWRE=";
+  env.CGO_ENABLED = if stdenv.hostPlatform.isDarwin then "1" else "0";
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "github.com/hashicorp/terraform/version.dev=no"
+  ];
 
-    ldflags = [
-      "-s"
-      "-w"
-      "-X 'github.com/hashicorp/terraform/version.dev=no'"
-    ];
+  nativeBuildInputs = [ installShellFiles ];
 
-    postPatch = ''
-      # Between go 1.23 and 1.24 the following GODEBUG setting was removed, and a new
-      # similar one was added.
-      # https://github.com/golang/go/issues/72111
-      # The setting is configured upstream due to the following timeouts caused by
-      # the TLS handshake using post-quantum crypto with servers that don't support it
-      # https://tldr.fail/
-      substituteInPlace go.mod \
-        --replace-quiet 'godebug tlskyber=0' 'godebug tlsmlkem=0'
-    '';
-
-    nativeBuildInputs = [ installShellFiles ];
-
-    postInstall = ''
-      # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/bash.go#L8
+  # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/bash.go#L8
+  postInstall = ''
       installShellCompletion --bash --name terraform <(echo complete -C terraform terraform)
-    '';
+  '';
 
-    preCheck = ''
-      export HOME=$TMPDIR
-      export TF_SKIP_REMOTE_TESTS=1
-    '';
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    versionCheckHook
+  ];
 
-    subPackages = [ "." ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  preCheck = ''
+    export TF_SKIP_REMOTE_TESTS=1
+  '';
+
+  passthru = {
+    withPlugins =
+      pluginFunction:
+      let
+        actualPlugins = pluginFunction finalAttrs.finalPackage.plugins;
+
+        # Wrap PATH of plugins propagatedBuildInputs, plugins may have runtime dependencies on external binaries
+        wrapperInputs = lib.unique (
+          lib.flatten (lib.catAttrs "propagatedBuildInputs" (builtins.filter (x: x != null) actualPlugins))
+        );
+      in
+      # Don't bother wrapping unless we actually have plugins, since the wrapper will stop automatic downloading
+      # of plugins, which might be counterintuitive if someone just wants a vanilla Terraform.
+      if actualPlugins != [ ] then
+        lib.appendToName "with-plugins" (
+          stdenv.mkDerivation {
+            inherit (finalAttrs.finalPackage)
+              meta
+              pname
+              version
+              ;
+            nativeBuildInputs = [ makeWrapper ];
+
+            buildCommand = ''
+              # Create wrappers for terraform plugins because Terraform only
+              # walks inside of a tree of files.
+              for providerDir in ${toString actualPlugins}
+              do
+                for file in $(find $providerDir/libexec/terraform-providers -type f)
+                do
+                  relFile=''${file#$providerDir/}
+                  mkdir -p $out/$(dirname $relFile)
+                  makeWrapper "$file" "$out/$relFile"
+                done
+              done
+
+              # Create a wrapper for terraform to point it to the plugins dir.
+              mkdir -p $out/bin/
+              makeWrapper "${lib.getExe finalAttrs.finalPackage}" "$out/bin/${finalAttrs.finalPackage.meta.mainProgram}" \
+                --set NIX_TERRAFORM_PLUGIN_DIR $out/libexec/terraform-providers \
+                --prefix PATH : "${lib.makeBinPath wrapperInputs}"
+            '';
+          }
+        )
+      else
+        finalAttrs.finalPackage;
+    full = finalAttrs.finalPackage.withPlugins (
+      p: lib.filter lib.isDerivation (lib.attrValues p.actualProviders)
+    );
+    plugins = removeAttrs terraform-providers [
+      "override"
+      "overrideDerivation"
+      "recurseForDerivations"
+    ];
 
-    passthru = {
-      inherit plugins;
-      tests = { inherit terraform_plugins_test; };
-    };
+    tests = {
+      terraform_plugins_test =
+        let
+          mainTf = writeText "main.tf" ''
+            terraform {
+              required_providers {
+                random = {
+                  source  = "hashicorp/random"
+                }
+              }
+            }
 
-    meta = {
-      description = "Tool for building, changing, and versioning infrastructure";
-      homepage = "https://www.terraform.io/";
-      changelog = "https://github.com/hashicorp/terraform/blob/v${version}/CHANGELOG.md";
-      license = lib.licenses.bsl11;
-      maintainers = with lib.maintainers; [
-        Chili-Man
-        kalbasit
-        timstott
-        zimbatm
-        zowoq
-        techknowlogick
-        qjoly
-      ];
-      mainProgram = "terraform";
-    };
-  };
+            resource "random_id" "server" {
+              keepers = {
+                ami_id = var.ami_id
+              }
 
-  terraform_plugins_test =
-    let
-      mainTf = writeText "main.tf" ''
-        resource "random_id" "test" {}
-      '';
-      terraform = (pluggable package).withPlugins (p: [ p.hashicorp_random ]);
-      test = runCommand "terraform-plugin-test" { buildInputs = [ terraform ]; } ''
-        set -e
-        # make it fail outside of sandbox
-        export HTTP_PROXY=http://127.0.0.1:0 HTTPS_PROXY=https://127.0.0.1:0
-        cp ${mainTf} main.tf
-        terraform init
-        touch $out
-      '';
-    in
-    test;
-
-  pluggable =
-    terraform:
-    let
-      withPlugins =
-        plugins:
-        let
-          actualPlugins = plugins terraform.plugins;
-
-          # Wrap PATH of plugins propagatedBuildInputs, plugins may have runtime dependencies on external binaries
-          wrapperInputs = lib.unique (
-            lib.flatten (lib.catAttrs "propagatedBuildInputs" (builtins.filter (x: x != null) actualPlugins))
-          );
-
-          passthru = {
-            withPlugins = newplugins: withPlugins (x: newplugins x ++ actualPlugins);
-            full = withPlugins (p: lib.filter lib.isDerivation (lib.attrValues p.actualProviders));
-
-            # Expose wrappers around the override* functions of the terraform
-            # derivation.
-            #
-            # Note that this does not behave as anyone would expect if plugins
-            # are specified. The overrides are not on the user-visible wrapper
-            # derivation but instead on the function application that eventually
-            # generates the wrapper. This means:
-            #
-            # 1. When using overrideAttrs, only `passthru` attributes will
-            #    become visible on the wrapper derivation. Other overrides that
-            #    modify the derivation *may* still have an effect, but it can be
-            #    difficult to follow.
-            #
-            # 2. Other overrides may work if they modify the terraform
-            #    derivation, or they may have no effect, depending on what
-            #    exactly is being changed.
-            #
-            # 3. Specifying overrides on the wrapper is unsupported.
-            #
-            # See nixpkgs#158620 for details.
-            overrideDerivation = f: (pluggable (terraform.overrideDerivation f)).withPlugins plugins;
-            overrideAttrs = f: (pluggable (terraform.overrideAttrs f)).withPlugins plugins;
-            override = x: (pluggable (terraform.override x)).withPlugins plugins;
-          };
+              byte_length = 8
+            }
+          '';
+          terraform = finalAttrs.finalPackage.withPlugins (p: [ p.hashicorp_random ]);
         in
-        # Don't bother wrapping unless we actually have plugins, since the wrapper will stop automatic downloading
-        # of plugins, which might be counterintuitive if someone just wants a vanilla Terraform.
-        if actualPlugins == [ ] then
-          terraform.overrideAttrs (orig: {
-            passthru = orig.passthru // passthru;
-          })
-        else
-          lib.appendToName "with-plugins" (
-            stdenv.mkDerivation {
-              inherit (terraform) meta pname version;
-              nativeBuildInputs = [ makeWrapper ];
-
-              # Expose the passthru set with the override functions
-              # defined above, as well as any passthru values already
-              # set on `terraform` at this point (relevant in case a
-              # user overrides attributes).
-              passthru = terraform.passthru // passthru;
-
-              buildCommand = ''
-                # Create wrappers for terraform plugins because Terraform only
-                # walks inside of a tree of files.
-                for providerDir in ${toString actualPlugins}
-                do
-                  for file in $(find $providerDir/libexec/terraform-providers -type f)
-                  do
-                    relFile=''${file#$providerDir/}
-                    mkdir -p $out/$(dirname $relFile)
-                    cat <<WRAPPER > $out/$relFile
-                #!${runtimeShell}
-                exec "$file" "$@"
-                WRAPPER
-                    chmod +x $out/$relFile
-                  done
-                done
+        runCommand "terraform-plugin-test" { buildInputs = [ terraform ]; } ''
+          cp ${mainTf} main.tf
+          terraform init -backend=false -json-into=$out
+        '';
+    };
+  };
 
-                # Create a wrapper for terraform to point it to the plugins dir.
-                mkdir -p $out/bin/
-                makeWrapper "${terraform}/bin/terraform" "$out/bin/terraform" \
-                  --set NIX_TERRAFORM_PLUGIN_DIR $out/libexec/terraform-providers \
-                  --prefix PATH : "${lib.makeBinPath wrapperInputs}"
-              '';
-            }
-          );
-    in
-    withPlugins (_: [ ]);
-
-  plugins = removeAttrs terraform-providers [
-    "override"
-    "overrideDerivation"
-    "recurseForDerivations"
-  ];
-in
-pluggable package
+  meta = {
+    description = "Tool for building, changing, and versioning infrastructure";
+    homepage = "https://www.terraform.io/";
+    changelog = "https://github.com/hashicorp/terraform/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.bsl11;
+    maintainers = with lib.maintainers; [
+      Chili-Man
+      kalbasit
+      timstott
+      zimbatm
+      zowoq
+      techknowlogick
+      qjoly
+    ];
+    mainProgram = "terraform";
+  };
+})
