From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs: Add config.derivationMeta
Date: Mon, 01 Dec 2025 20:09:00 +0000
Message-ID: <466932.patch.288f9457a941@nixpkgs.nixlore.dev>
In-Reply-To: <466932@nixpkgs.nixlore.dev>
References: <466932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466932/commits/288f9457a941d352934c8fa3eed19d4f6c5dd970
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables support for the proposed `derivation-meta` feature in Nix,
allowing derivations to convey metadata without affecting output
hashing and causing mass rebuilds.
---
 pkgs/stdenv/generic/make-derivation.nix | 12 ++++++++++--
 pkgs/top-level/config.nix               |  9 +++++++++
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 8ae991cb5366..a2f8bea726cf 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -388,6 +388,7 @@ let
       # no package has `doCheck = true`.
       doCheck' = doCheck && canExecuteHostOnBuild;
       doInstallCheck' = doInstallCheck && canExecuteHostOnBuild;
+      enableDerivationMeta = __structuredAttrs && config.derivationMeta;
 
       separateDebugInfo' =
         let
@@ -644,8 +645,12 @@ let
             # TODO: remove platform condition
             # Enabling this check could be a breaking change as it requires to edit nix.conf
             # NixOS module already sets gccarch, unsure of nix installers and other distributions
-            ${if requiredSystemFeaturesShouldBeSet then "requiredSystemFeatures" else null} =
-              attrs.requiredSystemFeatures or [ ] ++ gccArchFeature;
+            ${
+              if requiredSystemFeaturesShouldBeSet || enableDerivationMeta then "requiredSystemFeatures" else null
+            } =
+              attrs.requiredSystemFeatures or [ ]
+              ++ optionals requiredSystemFeaturesShouldBeSet gccArchFeature
+              ++ optionals enableDerivationMeta [ "derivation-meta" ];
           }
           // optionalAttrs buildIsDarwin (
             let
@@ -810,6 +815,8 @@ let
       mainProgram = meta.mainProgram or null;
       env' = env // lib.optionalAttrs (mainProgram != null) { NIX_MAIN_PROGRAM = mainProgram; };
 
+      enableDerivationMeta = __structuredAttrs && config.derivationMeta;
+
       derivationArg = makeDerivationArgument (
         removeAttrs attrs [
           "meta"
@@ -818,6 +825,7 @@ let
           "env"
         ]
         // lib.optionalAttrs __structuredAttrs { env = checkedEnv; }
+        // lib.optionalAttrs enableDerivationMeta { __meta = meta; }
         // {
           cmakeFlags = makeCMakeFlags attrs;
           mesonFlags = makeMesonFlags attrs;
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index c8e8a3f58590..8fb71bbf8145 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -53,6 +53,15 @@ let
 
     # Config options
 
+    derivationMeta = mkOption {
+      description = ''
+        Whether to store `meta` information in the derivations.
+
+        This requires a Nix evaluator and builder(s) with [`derivation-meta`](https://nix.dev/manual/nix/latest/development/experimental-features.html#xp-feature-derivation-meta) enabled.
+      '';
+      default = false;
+    };
+
     warnUndeclaredOptions = mkOption {
       description = "Whether to warn when `config` contains an unrecognized attribute.";
       type = types.bool;
