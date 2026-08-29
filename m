From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] terraform: refactor
Date: Sat, 29 Aug 2026 08:04:41 +0000
Message-ID: <557625.patch.88b583f9e222@nixpkgs.nixlore.dev>
In-Reply-To: <557625@nixpkgs.nixlore.dev>
References: <557625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557625/commits/88b583f9e222687f2c3c745a7c61b554fb4c43b4
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove mkTerraform

- don't expose terraform_plugins_test

- move terraform_1 to aliases
---
 .../networking/cluster/terraform/default.nix  | 217 ++++++++----------
 pkgs/top-level/aliases.nix                    |   3 +
 pkgs/top-level/all-packages.nix               |   8 +-
 3 files changed, 99 insertions(+), 129 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index 9b2e5322f2d7..57505ea009ea 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -13,93 +13,102 @@
 }:
 
 let
-  generic =
-    {
-      version,
-      hash,
-      vendorHash ? null,
-      ...
-    }@attrs:
-    let
-      attrs' = removeAttrs attrs [
-        "version"
-        "hash"
-        "vendorHash"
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
       ];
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
     in
-    buildGoModule (
-      {
-        pname = "terraform";
-        inherit version vendorHash;
-
-        src = fetchFromGitHub {
-          owner = "hashicorp";
-          repo = "terraform";
-          rev = "v${version}";
-          inherit hash;
-        };
-
-        # Set CGO_ENABLED based on platform:
-        # - Linux: CGO_ENABLED=0 for static linking (avoids LTO plugin issues)
-        # - Darwin: CGO_ENABLED=1 to avoid DNS resolution issues
-        # See: https://github.com/hashicorp/terraform/blob/main/BUILDING.md
-        env.CGO_ENABLED = if stdenv.hostPlatform.isDarwin then "1" else "0";
-
-        ldflags = [
-          "-s"
-          "-w"
-          "-X 'github.com/hashicorp/terraform/version.dev=no'"
-        ];
-
-        postPatch = ''
-          # Between go 1.23 and 1.24 the following GODEBUG setting was removed, and a new
-          # similar one was added.
-          # https://github.com/golang/go/issues/72111
-          # The setting is configured upstream due to the following timeouts caused by
-          # the TLS handshake using post-quantum crypto with servers that don't support it
-          # https://tldr.fail/
-          substituteInPlace go.mod \
-            --replace-quiet 'godebug tlskyber=0' 'godebug tlsmlkem=0'
-        '';
-        postConfigure = ''
-          # speakeasy hardcodes /bin/stty https://github.com/bgentry/speakeasy/issues/22
-          substituteInPlace vendor/github.com/bgentry/speakeasy/speakeasy_unix.go \
-            --replace-fail "/bin/stty" "${coreutils}/bin/stty"
-        '';
-
-        nativeBuildInputs = [ installShellFiles ];
-
-        postInstall = ''
-          # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/bash.go#L8
-          installShellCompletion --bash --name terraform <(echo complete -C terraform terraform)
-        '';
-
-        preCheck = ''
-          export HOME=$TMPDIR
-          export TF_SKIP_REMOTE_TESTS=1
-        '';
-
-        subPackages = [ "." ];
-
-        meta = {
-          description = "Tool for building, changing, and versioning infrastructure";
-          homepage = "https://www.terraform.io/";
-          changelog = "https://github.com/hashicorp/terraform/blob/v${version}/CHANGELOG.md";
-          license = lib.licenses.bsl11;
-          maintainers = with lib.maintainers; [
-            Chili-Man
-            kalbasit
-            timstott
-            zimbatm
-            zowoq
-            techknowlogick
-            qjoly
-          ];
-          mainProgram = "terraform";
-        };
-      }
-      // attrs'
-    );
+    test;
 
   pluggable =
     terraform:
@@ -195,40 +204,4 @@ let
     "recurseForDerivations"
   ];
 in
-rec {
-  # Constructor for other terraform versions
-  mkTerraform = attrs: pluggable (generic attrs);
-
-  terraform_1 = mkTerraform {
-    version = "1.16.0";
-    hash = "sha256-zVBnNDxQcN5mmqWBZQjeGXZDmWXNS4xrnimVc7TBgNc=";
-    vendorHash = "sha256-qcP6QJdq8l9S2wRJPANqanEu95qmb09BVpLjwJ95peM=";
-    patches = [ ./provider-path-0_15.patch ];
-    passthru = {
-      inherit plugins;
-      tests = { inherit terraform_plugins_test; };
-    };
-  };
-
-  # Tests that the plugins are being used. Terraform looks at the specific
-  # file pattern and if the plugin is not found it will try to download it
-  # from the Internet. With sandboxing enable this test will fail if that is
-  # the case.
-  terraform_plugins_test =
-    let
-      mainTf = writeText "main.tf" ''
-        resource "random_id" "test" {}
-      '';
-      terraform = terraform_1.withPlugins (p: [ p.hashicorp_random ]);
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
-}
+pluggable package
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5a2a5eaade61..43cee01bc96a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1676,6 +1676,7 @@ mapAliases {
   minio_legacy_fs = throw "'minio_legacy_fs' has been removed. Users should migrate to alternatives such as Garage, SeaweedFS, or Ceph. S3-compatible clients such as rclone can be used to move data."; # Added 2026-02-02
   minizincide = warnAlias "'minizincide' has been renamed to 'minizinc-ide'" minizinc-ide; # Added 2026-01-03
   minizip2 = throw "'minizip2' has been renamed to/replaced by 'minizip-ng'"; # Converted to throw 2025-10-27
+  mkTerraform = throw "'mkTerraform' has been removed"; # Added 2026-08-29
   mkYarnModules = throw "'yarn2nix' and its tooling has been removed as it was unusable within nodePackages. Use the standard yarn v1 hooks available in nixpkgs instead."; # Added 2026-04-25
   mkYarnPackage = throw "'yarn2nix' and its tooling has been removed as it was unusable within nodePackages. Use the standard yarn v1 hooks available in nixpkgs instead."; # Added 2026-04-25
   mlir_16 = throw "mlir_16 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
@@ -2438,6 +2439,8 @@ mapAliases {
   termbook = throw "'termbook' has been removed because it is not maintained upstream and has insecure dependencies."; # Added 2025-12-01
   terminus-nerdfont = throw "'terminus-nerdfont' has been renamed to/replaced by 'nerd-fonts.terminess-ttf'"; # Converted to throw 2025-10-27
   termite = throw "'termite' has been removed as it was broken and unmaintained upstream"; # Added 2026-05-22
+  terraform_1 = warnAlias "'terraform_1' has been renamed to/replaced by 'terraform'" terraform; # Added 2026-08-29
+  terraform_plugins_test = throw "'terraform_plugins_test' has been renamed to/replaced by 'terraform.tests.terraform_plugins_test'"; # Added 2026-08-29
   testVersion = throw "'testVersion' has been renamed to/replaced by 'testers.testVersion'"; # Converted to throw 2025-10-27
   tet = throw "'tet' has been removed for lack of maintenance"; # Added 2025-10-12
   tewi-font = throw "'tewi-font' has been removed because it was removed from upstream"; # Added 2025-12-18
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c340046ce94..ab810d4572b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10642,13 +10642,7 @@ with pkgs;
     hasktags = haskellPackages.hasktags;
   };
 
-  inherit (callPackage ../applications/networking/cluster/terraform { })
-    mkTerraform
-    terraform_1
-    terraform_plugins_test
-    ;
-
-  terraform = terraform_1;
+  terraform = callPackage ../applications/networking/cluster/terraform { };
 
   terraform-providers = recurseIntoAttrs (
     callPackage ../applications/networking/cluster/terraform-providers { }
