From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terraform: move to pkgs/by-name
Date: Sat, 29 Aug 2026 08:04:42 +0000
Message-ID: <557625.patch.f2cee69a5687@nixpkgs.nixlore.dev>
In-Reply-To: <557625@nixpkgs.nixlore.dev>
References: <557625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557625/commits/f2cee69a5687797b81c19c197a0771c8774560a7
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform/default.nix  | 207 ------------------
 .../terraform/provider-path-0_15.patch        |  24 --
 pkgs/by-name/te/terraform/package.nix         | 207 ++++++++++++++++++
 .../te/terraform/provider-path-0_15.patch     |  24 ++
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 231 insertions(+), 233 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/terraform/default.nix
 delete mode 100644 pkgs/applications/networking/cluster/terraform/provider-path-0_15.patch
 create mode 100644 pkgs/by-name/te/terraform/package.nix
 create mode 100644 pkgs/by-name/te/terraform/provider-path-0_15.patch

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
deleted file mode 100644
index 57505ea009ea..000000000000
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ /dev/null
@@ -1,207 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  makeWrapper,
-  coreutils,
-  runCommand,
-  runtimeShell,
-  writeText,
-  terraform-providers,
-  installShellFiles,
-}:
-
-let
-  package = buildGoModule rec {
-    pname = "terraform";
-    version = "1.16.0";
-
-    src = fetchFromGitHub {
-      owner = "hashicorp";
-      repo = "terraform";
-      rev = "v${version}";
-      hash = "sha256-zVBnNDxQcN5mmqWBZQjeGXZDmWXNS4xrnimVc7TBgNc=";
-    };
-
-    vendorHash = "sha256-qcP6QJdq8l9S2wRJPANqanEu95qmb09BVpLjwJ95peM=";
-
-    patches = [ ./provider-path-0_15.patch ];
-
-    # Set CGO_ENABLED based on platform:
-    # - Linux: CGO_ENABLED=0 for static linking (avoids LTO plugin issues)
-    # - Darwin: CGO_ENABLED=1 to avoid DNS resolution issues
-    # See: https://github.com/hashicorp/terraform/blob/main/BUILDING.md
-    env.CGO_ENABLED = if stdenv.hostPlatform.isDarwin then "1" else "0";
-
-    ldflags = [
-      "-s"
-      "-w"
-      "-X 'github.com/hashicorp/terraform/version.dev=no'"
-    ];
-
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
-    postConfigure = ''
-      # speakeasy hardcodes /bin/stty https://github.com/bgentry/speakeasy/issues/22
-      substituteInPlace vendor/github.com/bgentry/speakeasy/speakeasy_unix.go \
-        --replace-fail "/bin/stty" "${coreutils}/bin/stty"
-    '';
-
-    nativeBuildInputs = [ installShellFiles ];
-
-    postInstall = ''
-      # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/bash.go#L8
-      installShellCompletion --bash --name terraform <(echo complete -C terraform terraform)
-    '';
-
-    preCheck = ''
-      export HOME=$TMPDIR
-      export TF_SKIP_REMOTE_TESTS=1
-    '';
-
-    subPackages = [ "." ];
-
-    passthru = {
-      inherit plugins;
-      tests = { inherit terraform_plugins_test; };
-    };
-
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
-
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
-        in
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
-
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
diff --git a/pkgs/applications/networking/cluster/terraform/provider-path-0_15.patch b/pkgs/applications/networking/cluster/terraform/provider-path-0_15.patch
deleted file mode 100644
index c98cb8c2d56f..000000000000
--- a/pkgs/applications/networking/cluster/terraform/provider-path-0_15.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff -Naur terraform.old/internal/command/init_run.go terraform.new/internal/command/init_run.go
---- terraform.old/internal/command/init_run.go
-+++ terraform.new/internal/command/init_run.go
-@@ -6,6 +6,7 @@
- import (
- 	"errors"
- 	"fmt"
-+	"os"
- 	"strings"
- 
- 	"github.com/hashicorp/hcl/v2"
-@@ -76,6 +77,11 @@
- 	if c.forceInitCopy {
- 		c.migrateState = true
- 	}
- 
-+	val, ok := os.LookupEnv("NIX_TERRAFORM_PLUGIN_DIR")
-+	if ok {
-+		initArgs.PluginPath = append(initArgs.PluginPath, val)
-+	}
-+
- 	if len(initArgs.PluginPath) > 0 {
- 		c.pluginPath = initArgs.PluginPath
- 	}
diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
new file mode 100644
index 000000000000..57505ea009ea
--- /dev/null
+++ b/pkgs/by-name/te/terraform/package.nix
@@ -0,0 +1,207 @@
+{
+  stdenv,
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  coreutils,
+  runCommand,
+  runtimeShell,
+  writeText,
+  terraform-providers,
+  installShellFiles,
+}:
+
+let
+  package = buildGoModule rec {
+    pname = "terraform";
+    version = "1.16.0";
+
+    src = fetchFromGitHub {
+      owner = "hashicorp";
+      repo = "terraform";
+      rev = "v${version}";
+      hash = "sha256-zVBnNDxQcN5mmqWBZQjeGXZDmWXNS4xrnimVc7TBgNc=";
+    };
+
+    vendorHash = "sha256-qcP6QJdq8l9S2wRJPANqanEu95qmb09BVpLjwJ95peM=";
+
+    patches = [ ./provider-path-0_15.patch ];
+
+    # Set CGO_ENABLED based on platform:
+    # - Linux: CGO_ENABLED=0 for static linking (avoids LTO plugin issues)
+    # - Darwin: CGO_ENABLED=1 to avoid DNS resolution issues
+    # See: https://github.com/hashicorp/terraform/blob/main/BUILDING.md
+    env.CGO_ENABLED = if stdenv.hostPlatform.isDarwin then "1" else "0";
+
+    ldflags = [
+      "-s"
+      "-w"
+      "-X 'github.com/hashicorp/terraform/version.dev=no'"
+    ];
+
+    postPatch = ''
+      # Between go 1.23 and 1.24 the following GODEBUG setting was removed, and a new
+      # similar one was added.
+      # https://github.com/golang/go/issues/72111
+      # The setting is configured upstream due to the following timeouts caused by
+      # the TLS handshake using post-quantum crypto with servers that don't support it
+      # https://tldr.fail/
+      substituteInPlace go.mod \
+        --replace-quiet 'godebug tlskyber=0' 'godebug tlsmlkem=0'
+    '';
+    postConfigure = ''
+      # speakeasy hardcodes /bin/stty https://github.com/bgentry/speakeasy/issues/22
+      substituteInPlace vendor/github.com/bgentry/speakeasy/speakeasy_unix.go \
+        --replace-fail "/bin/stty" "${coreutils}/bin/stty"
+    '';
+
+    nativeBuildInputs = [ installShellFiles ];
+
+    postInstall = ''
+      # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/bash.go#L8
+      installShellCompletion --bash --name terraform <(echo complete -C terraform terraform)
+    '';
+
+    preCheck = ''
+      export HOME=$TMPDIR
+      export TF_SKIP_REMOTE_TESTS=1
+    '';
+
+    subPackages = [ "." ];
+
+    passthru = {
+      inherit plugins;
+      tests = { inherit terraform_plugins_test; };
+    };
+
+    meta = {
+      description = "Tool for building, changing, and versioning infrastructure";
+      homepage = "https://www.terraform.io/";
+      changelog = "https://github.com/hashicorp/terraform/blob/v${version}/CHANGELOG.md";
+      license = lib.licenses.bsl11;
+      maintainers = with lib.maintainers; [
+        Chili-Man
+        kalbasit
+        timstott
+        zimbatm
+        zowoq
+        techknowlogick
+        qjoly
+      ];
+      mainProgram = "terraform";
+    };
+  };
+
+  terraform_plugins_test =
+    let
+      mainTf = writeText "main.tf" ''
+        resource "random_id" "test" {}
+      '';
+      terraform = (pluggable package).withPlugins (p: [ p.hashicorp_random ]);
+      test = runCommand "terraform-plugin-test" { buildInputs = [ terraform ]; } ''
+        set -e
+        # make it fail outside of sandbox
+        export HTTP_PROXY=http://127.0.0.1:0 HTTPS_PROXY=https://127.0.0.1:0
+        cp ${mainTf} main.tf
+        terraform init
+        touch $out
+      '';
+    in
+    test;
+
+  pluggable =
+    terraform:
+    let
+      withPlugins =
+        plugins:
+        let
+          actualPlugins = plugins terraform.plugins;
+
+          # Wrap PATH of plugins propagatedBuildInputs, plugins may have runtime dependencies on external binaries
+          wrapperInputs = lib.unique (
+            lib.flatten (lib.catAttrs "propagatedBuildInputs" (builtins.filter (x: x != null) actualPlugins))
+          );
+
+          passthru = {
+            withPlugins = newplugins: withPlugins (x: newplugins x ++ actualPlugins);
+            full = withPlugins (p: lib.filter lib.isDerivation (lib.attrValues p.actualProviders));
+
+            # Expose wrappers around the override* functions of the terraform
+            # derivation.
+            #
+            # Note that this does not behave as anyone would expect if plugins
+            # are specified. The overrides are not on the user-visible wrapper
+            # derivation but instead on the function application that eventually
+            # generates the wrapper. This means:
+            #
+            # 1. When using overrideAttrs, only `passthru` attributes will
+            #    become visible on the wrapper derivation. Other overrides that
+            #    modify the derivation *may* still have an effect, but it can be
+            #    difficult to follow.
+            #
+            # 2. Other overrides may work if they modify the terraform
+            #    derivation, or they may have no effect, depending on what
+            #    exactly is being changed.
+            #
+            # 3. Specifying overrides on the wrapper is unsupported.
+            #
+            # See nixpkgs#158620 for details.
+            overrideDerivation = f: (pluggable (terraform.overrideDerivation f)).withPlugins plugins;
+            overrideAttrs = f: (pluggable (terraform.overrideAttrs f)).withPlugins plugins;
+            override = x: (pluggable (terraform.override x)).withPlugins plugins;
+          };
+        in
+        # Don't bother wrapping unless we actually have plugins, since the wrapper will stop automatic downloading
+        # of plugins, which might be counterintuitive if someone just wants a vanilla Terraform.
+        if actualPlugins == [ ] then
+          terraform.overrideAttrs (orig: {
+            passthru = orig.passthru // passthru;
+          })
+        else
+          lib.appendToName "with-plugins" (
+            stdenv.mkDerivation {
+              inherit (terraform) meta pname version;
+              nativeBuildInputs = [ makeWrapper ];
+
+              # Expose the passthru set with the override functions
+              # defined above, as well as any passthru values already
+              # set on `terraform` at this point (relevant in case a
+              # user overrides attributes).
+              passthru = terraform.passthru // passthru;
+
+              buildCommand = ''
+                # Create wrappers for terraform plugins because Terraform only
+                # walks inside of a tree of files.
+                for providerDir in ${toString actualPlugins}
+                do
+                  for file in $(find $providerDir/libexec/terraform-providers -type f)
+                  do
+                    relFile=''${file#$providerDir/}
+                    mkdir -p $out/$(dirname $relFile)
+                    cat <<WRAPPER > $out/$relFile
+                #!${runtimeShell}
+                exec "$file" "$@"
+                WRAPPER
+                    chmod +x $out/$relFile
+                  done
+                done
+
+                # Create a wrapper for terraform to point it to the plugins dir.
+                mkdir -p $out/bin/
+                makeWrapper "${terraform}/bin/terraform" "$out/bin/terraform" \
+                  --set NIX_TERRAFORM_PLUGIN_DIR $out/libexec/terraform-providers \
+                  --prefix PATH : "${lib.makeBinPath wrapperInputs}"
+              '';
+            }
+          );
+    in
+    withPlugins (_: [ ]);
+
+  plugins = removeAttrs terraform-providers [
+    "override"
+    "overrideDerivation"
+    "recurseForDerivations"
+  ];
+in
+pluggable package
diff --git a/pkgs/by-name/te/terraform/provider-path-0_15.patch b/pkgs/by-name/te/terraform/provider-path-0_15.patch
new file mode 100644
index 000000000000..c98cb8c2d56f
--- /dev/null
+++ b/pkgs/by-name/te/terraform/provider-path-0_15.patch
@@ -0,0 +1,24 @@
+diff -Naur terraform.old/internal/command/init_run.go terraform.new/internal/command/init_run.go
+--- terraform.old/internal/command/init_run.go
++++ terraform.new/internal/command/init_run.go
+@@ -6,6 +6,7 @@
+ import (
+ 	"errors"
+ 	"fmt"
++	"os"
+ 	"strings"
+ 
+ 	"github.com/hashicorp/hcl/v2"
+@@ -76,6 +77,11 @@
+ 	if c.forceInitCopy {
+ 		c.migrateState = true
+ 	}
+ 
++	val, ok := os.LookupEnv("NIX_TERRAFORM_PLUGIN_DIR")
++	if ok {
++		initArgs.PluginPath = append(initArgs.PluginPath, val)
++	}
++
+ 	if len(initArgs.PluginPath) > 0 {
+ 		c.pluginPath = initArgs.PluginPath
+ 	}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab810d4572b4..4d71c28f9b71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10642,8 +10642,6 @@ with pkgs;
     hasktags = haskellPackages.hasktags;
   };
 
-  terraform = callPackage ../applications/networking/cluster/terraform { };
-
   terraform-providers = recurseIntoAttrs (
     callPackage ../applications/networking/cluster/terraform-providers { }
   );
