From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad{,-vpn}: 2026.3 -> 2026.4
Date: Mon, 17 Aug 2026 11:57:35 +0000
Message-ID: <553630.patch.a964821387d7@nixpkgs.nixlore.dev>
In-Reply-To: <553630@nixpkgs.nixlore.dev>
References: <553630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553630/commits/a964821387d78d6c7149909e337a7954aad3a1f0
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mullvad/mullvadvpn-app/releases/tag/2026.4

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../0001-distribution-configuration.patch     | 22 +++++++++----------
 pkgs/by-name/mu/mullvad-vpn/package.nix       |  2 +-
 pkgs/by-name/mu/mullvad/package.nix           |  6 ++---
 3 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-vpn/0001-distribution-configuration.patch b/pkgs/by-name/mu/mullvad-vpn/0001-distribution-configuration.patch
index 4c900f783886..7ce4f60c9230 100644
--- a/pkgs/by-name/mu/mullvad-vpn/0001-distribution-configuration.patch
+++ b/pkgs/by-name/mu/mullvad-vpn/0001-distribution-configuration.patch
@@ -1,8 +1,8 @@
 diff --git a/desktop/packages/mullvad-vpn/tasks/distribution.cjs b/desktop/packages/mullvad-vpn/tasks/distribution.cjs
-index 7b2bc36e08..ec027454a2 100644
+index ae1725c61d..1e51dcbad6 100644
 --- a/desktop/packages/mullvad-vpn/tasks/distribution.cjs
 +++ b/desktop/packages/mullvad-vpn/tasks/distribution.cjs
-@@ -28,6 +28,7 @@ function newConfig() {
+@@ -30,6 +30,7 @@
      publish: null,
      asar: true,
      compression: noCompression ? 'store' : 'normal',
@@ -10,7 +10,7 @@ index 7b2bc36e08..ec027454a2 100644
      extraResources: [
        { from: distAssets('ca.crt'), to: '.' },
        { from: distAssets('relays/relays.json'), to: '.' },
-@@ -180,11 +181,7 @@
+@@ -171,11 +172,7 @@
      linux: {
        target: [
          {
@@ -23,7 +23,7 @@ index 7b2bc36e08..ec027454a2 100644
            arch: getLinuxTargetArch(),
          },
        ],
-@@ -185,9 +181,6 @@ function newConfig() {
+@@ -185,9 +182,6 @@
        icon: distAssets('icon.icns'),
        extraFiles: [{ from: distAssets('linux/mullvad-gui-launcher.sh'), to: '.' }],
        extraResources: [
@@ -33,19 +33,19 @@ index 7b2bc36e08..ec027454a2 100644
        ],
      },
  
-@@ -494,6 +487,7 @@ function getMacArch() {
+@@ -524,6 +518,7 @@
  // than a non-tilde version component
  // https://docs.fedoraproject.org/en-US/packaging-guidelines/Versioning/#_complex_versioning
  function getLinuxVersion() {
 +  return "@version@";
-   const [version, ...prereleaseParts] = productVersion([]).split('-');
+   const [version, ...prereleaseParts] = productVersion().split('-');
    const [major, minor] = version.split('.');
    const prerelease = prereleaseParts.join('-');
-@@ -509,6 +503,7 @@ function getLinuxVersion() {
- // Returns the product version. The `args` argument is optional. Set it to `'semver'`
- // to get the version in semver format.
- function productVersion(extraArgs) {
+@@ -538,6 +533,7 @@
+ 
+ // Returns the product version.
+ function productVersion() {
 +  return "@version@";
-   const args = ['run', '-q', '--bin', 'mullvad-version', ...extraArgs];
+   const args = ['run', '-q', '--bin', 'mullvad-version'];
    return execFileSync('cargo', args, { encoding: 'utf-8' }).trim();
  }
diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 43319773ce13..7d74cd3bc1c1 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -18,7 +18,7 @@ buildNpmPackage (finalAttrs: {
   inherit (mullvad) src version;
 
   nodejs = nodejs_22;
-  npmDepsHash = "sha256-DWLMf+fHCm3hqKt25vmoZ+uEL90/hEpQS+5k8sBFo/c=";
+  npmDepsHash = "sha256-9IfPNfo3MJ7Ipvvlqm76iTh1d1RYFJfVZiKlh5ia8TM=";
 
   __structuredAttrs = true;
   strictDeps = true;
diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
index 6a15360f5e88..5f884993d310 100644
--- a/pkgs/by-name/mu/mullvad/package.nix
+++ b/pkgs/by-name/mu/mullvad/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mullvad";
-  version = "2026.3";
+  version = "2026.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -27,10 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "mullvadvpn-app";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-1Q+i7W0T0Qst5ziO9St6Pcg0GgHQC+NGtRNmyA3A33g=";
+    hash = "sha256-JEGxRNhPo4O7QJD2t1dMlmy/yo7y7TEpNz6EkpPb2U0=";
   };
 
-  cargoHash = "sha256-zcZjjAPiIfkbU1nKhjdxyWP6PvkLEUCNYwFzIzRXArE=";
+  cargoHash = "sha256-OZOoH6dgC9xU6l+2lt5m4+Pi4vWUumEK68v9S2o4IB4=";
 
   cargoBuildFlags =
     let
