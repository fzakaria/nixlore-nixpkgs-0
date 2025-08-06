From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kanidm_1_7: init at 1.7.1
Date: Wed, 06 Aug 2025 23:02:29 +0000
Message-ID: <430205.rc2258485958@nixpkgs.nixlore.dev>
In-Reply-To: <430205.patch.9b6cad46ea7f@nixpkgs.nixlore.dev>
References: <430205@nixpkgs.nixlore.dev> <430205.patch.9b6cad46ea7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430205#discussion_r2258485958
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -765,8 +765,18 @@ in
> [...]
> +      _module.args = { inherit kanidmVersion; };
> +    };
> +  kanidm-provisioning =
> +    kanidmVersion:
> +    runTest {
> +      imports = [ ./kanidm-provisioning.nix ];
> +      _module.args = { inherit kanidmVersion; };
> +    };

I personally find it a bit weird to break `nixosTests.kanidm` and `nixosTests.kanidm-provisioning` for this.

```bash
# nix-build -A nixosTests.kanidm
error: expression was expected to be a derivation or collection of derivations, but instead was a function

# nix-build -A nixosTests.kanidm-provisioning
error: expression was expected to be a derivation or collection of derivations, but instead was a function
```

If you don't want to add an entry to `nixos/tests/all-tests.nix` for every `kanidm_${versionUnderscored}`, then how about the following:

```diff
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 503ec07d6234..e1447d74579e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -772,18 +772,8 @@ in
   k3s = handleTest ./k3s { };
   kafka = handleTest ./kafka { };
   kanboard = runTest ./web-apps/kanboard.nix;
-  kanidm =
-    kanidmVersion:
-    runTest {
-      imports = [ ./kanidm.nix ];
-      _module.args = { inherit kanidmVersion; };
-    };
-  kanidm-provisioning =
-    kanidmVersion:
-    runTest {
-      imports = [ ./kanidm-provisioning.nix ];
-      _module.args = { inherit kanidmVersion; };
-    };
+  kanidm = runTest ./kanidm.nix;
+  kanidm-provisioning = runTest ./kanidm-provisioning.nix;
   karma = runTest ./karma.nix;
   kavita = runTest ./kavita.nix;
   kbd-setfont-decompress = runTest ./kbd-setfont-decompress.nix;
diff --git a/nixos/tests/kanidm-provisioning.nix b/nixos/tests/kanidm-provisioning.nix
index f51c34eae245..547de0d1ac8f 100644
--- a/nixos/tests/kanidm-provisioning.nix
+++ b/nixos/tests/kanidm-provisioning.nix
@@ -1,4 +1,4 @@
-{ kanidmVersion, pkgs, ... }:
+{ kanidmPackage, pkgs, ... }:
 let
   certs = import ./common/acme/server/snakeoil-certs.nix;
   serverDomain = certs.domain;
@@ -13,13 +13,13 @@ let
   provisionAdminPassword = "very-strong-password-for-admin";
   provisionIdmAdminPassword = "very-strong-password-for-idm-admin";
   provisionIdmAdminPassword2 = "very-strong-alternative-password-for-idm-admin";
-
-  kanidmPackage = pkgs."kanidmWithSecretProvisioning_${kanidmVersion}";
 in
 {
-  name = "kanidm-provisioning";
+  name = "kanidm-provisioning-${kanidmPackage.version}";
   meta.maintainers = with pkgs.lib.maintainers; [ oddlama ];
 
+  _module.args.kanidmPackage = pkgs.lib.mkDefault pkgs.kanidmWithSecretProvisioning;
+
   nodes.provision =
     { pkgs, lib, ... }:
     {
diff --git a/nixos/tests/kanidm.nix b/nixos/tests/kanidm.nix
index be91be64d2f0..9d918f156b2c 100644
--- a/nixos/tests/kanidm.nix
+++ b/nixos/tests/kanidm.nix
@@ -1,4 +1,4 @@
-{ kanidmVersion, pkgs, ... }:
+{ kanidmPackage, pkgs, ... }:
 let
   certs = import ./common/acme/server/snakeoil-certs.nix;
   serverDomain = certs.domain;
@@ -13,16 +13,16 @@ let
     cp ${certs."${serverDomain}".cert} $out/snakeoil.crt
     cp ${certs."${serverDomain}".key} $out/snakeoil.key
   '';
-
-  kanidmPackage = pkgs."kanidm_${kanidmVersion}";
 in
 {
-  name = "kanidm";
+  name = "kanidm-${kanidmPackage.version}";
   meta.maintainers = with pkgs.lib.maintainers; [
     Flakebi
     oddlama
   ];
 
+  _module.args.kanidmPackage = pkgs.lib.mkDefault pkgs.kanidm;
+
   nodes.server =
     { pkgs, ... }:
     {
diff --git a/pkgs/by-name/ka/kanidm/generic.nix b/pkgs/by-name/ka/kanidm/generic.nix
index 0810710fc854..a17555c01d1d 100644
--- a/pkgs/by-name/ka/kanidm/generic.nix
+++ b/pkgs/by-name/ka/kanidm/generic.nix
@@ -136,8 +136,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     tests = {
-      kanidm = nixosTests.kanidm versionUnderscored;
-      kanidm-provisioning = nixosTests.kanidm-provisioning versionUnderscored;
+      kanidm = nixosTests.kanidm.extend {
+        modules = [ { _module.args.kanidmPackage = kanidm; } ];
+      };
+      kanidm-provisioning = nixosTests.kanidm-provisioning.extend {
+        modules = [ { _module.args.kanidmPackage = kanidm.withSecretProvisioning; } ];
+      };
     };
 
     updateScript = lib.optionals (!enableSecretProvisioning) (nix-update-script {
```

```bash
# nix-instantiate -A nixosTests.kanidm -A nixosTests.kanidm-provisioning -A kanidm.tests -A kanidm_1_6.tests -A kanidm_1_7.tests
/nix/store/qs0brd2v054c5fd9dh6ps2cdfk10z0zy-vm-test-run-kanidm-1.6.4.drv
/nix/store/2sr7882a3ip10843ln6dyyqv0am80gd3-vm-test-run-kanidm-provisioning-1.6.4.drv
/nix/store/qs0brd2v054c5fd9dh6ps2cdfk10z0zy-vm-test-run-kanidm-1.6.4.drv
/nix/store/2sr7882a3ip10843ln6dyyqv0am80gd3-vm-test-run-kanidm-provisioning-1.6.4.drv
/nix/store/qs0brd2v054c5fd9dh6ps2cdfk10z0zy-vm-test-run-kanidm-1.6.4.drv
/nix/store/2sr7882a3ip10843ln6dyyqv0am80gd3-vm-test-run-kanidm-provisioning-1.6.4.drv
/nix/store/3g9c7krlhvsxlgyyas159fy7sss5v94d-vm-test-run-kanidm-1.7.1.drv
/nix/store/hq66v4fsmh3yr7fjfp52f5n3fmyr2y03-vm-test-run-kanidm-provisioning-1.7.1.drv

```
