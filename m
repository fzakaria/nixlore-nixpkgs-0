From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opentofu: refactor, use finalAttrs pattern
Date: Tue, 03 Nov 2026 12:02:08 +0000
Message-ID: <582657.patch.dbabdfd988ef@nixpkgs.nixlore.dev>
In-Reply-To: <582657@nixpkgs.nixlore.dev>
References: <582657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582657/commits/dbabdfd988ef74dd4eade07ff8ecd12caee6c209
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 pkgs/by-name/op/opentofu/package.nix | 307 ++++++++++++---------------
 1 file changed, 133 insertions(+), 174 deletions(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 651ed1ccdd81..3bf80f6331b4 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   makeWrapper,
   runCommand,
-  runtimeShell,
   versionCheckHook,
   writableTmpDirAsHomeHook,
   writeText,
@@ -13,189 +12,149 @@
   installShellFiles,
 }:
 
-let
-  package = buildGo127Module rec {
-    pname = "opentofu";
-    version = "1.13.5";
+buildGo127Module (finalAttrs: {
+  pname = "opentofu";
+  version = "1.13.5";
 
-    src = fetchFromGitHub {
-      owner = "opentofu";
-      repo = "opentofu";
-      tag = "v${version}";
-      hash = "sha256-OKcBYDmioqebxmU8rL8oFC0MyHOivDyc4FU2wI8uRAI=";
-    };
+  src = fetchFromGitHub {
+    owner = "opentofu";
+    repo = "opentofu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OKcBYDmioqebxmU8rL8oFC0MyHOivDyc4FU2wI8uRAI=";
+  };
 
-    vendorHash = "sha256-NwHu+t6GFPCGMLt9PHdz+PMAzcrUBGXwmi5vvl2NsEw=";
-    ldflags = [
-      "-s"
-      "-w"
-      "-X"
-      "github.com/opentofu/opentofu/version.dev=no"
-    ];
+  vendorHash = "sha256-NwHu+t6GFPCGMLt9PHdz+PMAzcrUBGXwmi5vvl2NsEw=";
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "github.com/opentofu/opentofu/version.dev=no"
+  ];
 
-    nativeBuildInputs = [ installShellFiles ];
-    patches = [ ./provider-path-1_12.patch ];
+  nativeBuildInputs = [ installShellFiles ];
+  patches = [ ./provider-path-1_12.patch ];
 
-    passthru = {
-      inherit plugins;
-      tests = {
-        inherit opentofu_plugins_test;
-      };
-    };
+  # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/bash.go#L8
+  postInstall = ''
+    installShellCompletion --bash --name tofu <(echo complete -C tofu tofu)
+  '';
 
-    # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/bash.go#L8
-    postInstall = ''
-      installShellCompletion --bash --name tofu <(echo complete -C tofu tofu)
-    '';
+  __darwinAllowLocalNetworking = true;
 
-    __darwinAllowLocalNetworking = true;
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    versionCheckHook
+  ];
 
-    nativeCheckInputs = [
-      writableTmpDirAsHomeHook
-      versionCheckHook
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  preCheck = ''
+    export TF_SKIP_REMOTE_TESTS=1
+  '';
+
+  subPackages = [ "./cmd/..." ];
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
+            passthru.withPlugins =
+              newPlugins: finalAttrs.finalPackage.withPlugins (p: newPlugins p ++ actualPlugins);
+
+            buildCommand = ''
+              # Create wrappers for terraform plugins because OpenTofu only
+              # walks inside of a tree of files.
+              # Also replace registry.terraform.io dir with registry.opentofu.org,
+              # so OpenTofu can find the plugins.
+              for providerDir in ${toString actualPlugins}
+              do
+                for file in $(find $providerDir/libexec/terraform-providers -type f)
+                do
+                  relFile=''${file#$providerDir/}
+                  relFile=''${relFile/registry.terraform.io/registry.opentofu.org}
+                  mkdir -p $out/$(dirname $relFile)
+                  makeWrapper "$file" "$out/$relFile"
+                done
+              done
+
+              # Create a wrapper for opentofu to point it to the plugins dir.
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
     ];
 
-    doInstallCheck = true;
-    versionCheckProgramArg = "version";
-
-    preCheck = ''
-      export TF_SKIP_REMOTE_TESTS=1
-    '';
-
-    subPackages = [ "./cmd/..." ];
-
-    meta = {
-      description = "Tool for building, changing, and versioning infrastructure";
-      homepage = "https://opentofu.org/";
-      changelog = "https://github.com/opentofu/opentofu/blob/v${version}/CHANGELOG.md";
-      license = lib.licenses.mpl20;
-      maintainers = with lib.maintainers; [
-        nickcao
-        zowoq
-      ];
-      mainProgram = "tofu";
-    };
-  };
-
-  opentofu_plugins_test =
-    let
-      mainTf = writeText "main.tf" ''
-        terraform {
-          required_providers {
-            random = {
-              source  = "hashicorp/random"
+    tests = {
+      opentofu_plugins_test =
+        let
+          mainTf = writeText "main.tf" ''
+            terraform {
+              required_providers {
+                random = {
+                  source  = "hashicorp/random"
+                }
+              }
             }
-          }
-        }
-
-        resource "random_id" "test" {}
-      '';
-      opentofu = (pluggable package).withPlugins (p: [ p.hashicorp_random ]);
-      test = runCommand "opentofu-plugin-test" { buildInputs = [ opentofu ]; } ''
-        # make it fail outside of sandbox
-        export HTTP_PROXY=http://127.0.0.1:0 HTTPS_PROXY=https://127.0.0.1:0
-        cp ${mainTf} main.tf
-        tofu init
-        touch $out
-      '';
-    in
-    test;
-
-  plugins = removeAttrs terraform-providers [
-    "override"
-    "overrideDerivation"
-    "recurseForDerivations"
-  ];
 
-  pluggable =
-    opentofu:
-    let
-      withPlugins =
-        plugins:
-        let
-          actualPlugins = plugins opentofu.plugins;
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
-            overrideDerivation = f: (pluggable (opentofu.overrideDerivation f)).withPlugins plugins;
-            overrideAttrs = f: (pluggable (opentofu.overrideAttrs f)).withPlugins plugins;
-            override = x: (pluggable (opentofu.override x)).withPlugins plugins;
-          };
-        in
-        # Don't bother wrapping unless we actually have plugins, since the wrapper will stop automatic downloading
-        # of plugins, which might be counterintuitive if someone just wants a vanilla Terraform.
-        if actualPlugins == [ ] then
-          opentofu.overrideAttrs (orig: {
-            passthru = orig.passthru // passthru;
-          })
-        else
-          lib.appendToName "with-plugins" (
-            stdenv.mkDerivation {
-              inherit (opentofu) meta pname version;
-              nativeBuildInputs = [ makeWrapper ];
-
-              # Expose the passthru set with the override functions
-              # defined above, as well as any passthru values already
-              # set on `terraform` at this point (relevant in case a
-              # user overrides attributes).
-              passthru = opentofu.passthru // passthru;
-
-              buildCommand = ''
-                # Create wrappers for terraform plugins because OpenTofu only
-                # walks inside of a tree of files.
-                # Also replace registry.terraform.io dir with registry.opentofu.org,
-                # so OpenTofu can find the plugins.
-                for providerDir in ${toString actualPlugins}
-                do
-                  for file in $(find $providerDir/libexec/terraform-providers -type f)
-                  do
-                    relFile=''${file#$providerDir/}
-                    relFile=''${relFile/registry.terraform.io/registry.opentofu.org}
-                    mkdir -p $out/$(dirname $relFile)
-                    cat <<WRAPPER > $out/$relFile
-                #!${runtimeShell}
-                exec "$file" "$@"
-                WRAPPER
-                    chmod +x $out/$relFile
-                  done
-                done
+            resource "random_id" "server" {
+              keepers = {
+                ami_id = var.ami_id
+              }
 
-                # Create a wrapper for opentofu to point it to the plugins dir.
-                mkdir -p $out/bin/
-                makeWrapper "${opentofu}/bin/tofu" "$out/bin/tofu" \
-                  --set NIX_TERRAFORM_PLUGIN_DIR $out/libexec/terraform-providers \
-                  --prefix PATH : "${lib.makeBinPath wrapperInputs}"
-              '';
+              byte_length = 8
             }
-          );
-    in
-    withPlugins (_: [ ]);
-in
-pluggable package
+          '';
+          opentofu = finalAttrs.finalPackage.withPlugins (p: [ p.hashicorp_random ]);
+        in
+        runCommand "opentofu-plugin-test" { buildInputs = [ opentofu ]; } ''
+          cp ${mainTf} main.tf
+          tofu init -backend=false
+          touch $out
+        '';
+    };
+  };
+
+  meta = {
+    description = "Tool for building, changing, and versioning infrastructure";
+    homepage = "https://opentofu.org/";
+    changelog = "https://github.com/opentofu/opentofu/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
+      nickcao
+      zowoq
+    ];
+    mainProgram = "tofu";
+  };
+})
