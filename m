From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ntpd-rs: cleanup
Date: Mon, 16 Mar 2026 21:03:54 +0000
Message-ID: <500513.patch.2ed40c2d5ff1@nixpkgs.nixlore.dev>
In-Reply-To: <500513@nixpkgs.nixlore.dev>
References: <500513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500513/commits/2ed40c2d5ff18000e06a697a98f9db1a4c8a029a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntpd-rs/package.nix | 44 +++++++++++++----------------
 1 file changed, 20 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
index ceacf343dc40..0772d3e139d0 100644
--- a/pkgs/by-name/nt/ntpd-rs/package.nix
+++ b/pkgs/by-name/nt/ntpd-rs/package.nix
@@ -1,14 +1,13 @@
 {
-  lib,
-  stdenv,
-  rustPlatform,
   fetchFromGitHub,
-  ntpd-rs,
   installShellFiles,
-  pandoc,
-  nixosTests,
+  lib,
   nix-update-script,
-  testers,
+  nixosTests,
+  pandoc,
+  rustPlatform,
+  stdenvNoCC,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -25,8 +24,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-DXAy/K70sNhVOjDOd6G/juE7JgmewPzGHZDeXAOZ1+s=";
 
   nativeBuildInputs = [
-    pandoc
     installShellFiles
+    pandoc
   ];
 
   # These fail based on timestamp issues with bundled certificates
@@ -53,7 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postPatch = ''
     substituteInPlace utils/generate-man.sh \
-      --replace-fail 'utils/pandoc.sh' 'pandoc'
+      --replace-fail 'utils/pandoc.sh' '${lib.getExe pandoc}'
   '';
 
   postBuild = ''
@@ -61,41 +60,38 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   postInstall = ''
-    install -Dm444 -t $out/lib/systemd/system docs/examples/conf/{ntpd-rs,ntpd-rs-metrics}.service
     installManPage docs/precompiled/man/{ntp.toml.5,ntp-ctl.8,ntp-daemon.8,ntp-metrics-exporter.8}
+    install -Dm444 docs/examples/conf/{ntpd-rs,ntpd-rs-metrics}.service \
+      --target-directory="$out"/lib/systemd/system
   '';
 
   outputs = [
-    "out"
     "man"
+    "out"
   ];
 
-  passthru = {
-    tests = {
-      nixos = lib.optionalAttrs stdenv.hostPlatform.isLinux nixosTests.ntpd-rs;
-      version = testers.testVersion {
-        package = ntpd-rs;
-        inherit (finalAttrs) version;
-      };
-    };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
+  passthru = {
+    tests.nixos = lib.optionalAttrs stdenvNoCC.hostPlatform.isLinux nixosTests.ntpd-rs;
     updateScript = nix-update-script { };
   };
 
   meta = {
+    changelog = "https://github.com/pendulum-project/ntpd-rs/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = "Full-featured implementation of the Network Time Protocol";
     homepage = "https://tweedegolf.nl/en/pendulum";
-    changelog = "https://github.com/pendulum-project/ntpd-rs/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = with lib.licenses; [
-      mit # or
-      asl20
+      asl20 # OR
+      mit
     ];
+    mainProgram = "ntp-ctl";
     maintainers = with lib.maintainers; [
       fpletz
       getchoo
     ];
-    mainProgram = "ntp-ctl";
     # note: Undefined symbols for architecture x86_64: "_ntp_adjtime"
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
+    broken = with stdenvNoCC.hostPlatform; (isDarwin && isx86_64);
   };
 })
