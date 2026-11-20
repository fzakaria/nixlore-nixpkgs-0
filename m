From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurral: 2.13.0 -> 3.0.1
Date: Fri, 20 Nov 2026 15:34:02 +0000
Message-ID: <590890.patch.5cdc9d851641@nixpkgs.nixlore.dev>
In-Reply-To: <590890@nixpkgs.nixlore.dev>
References: <590890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590890/commits/5cdc9d851641880832486aa9e2163261c49c4e61
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 .../manual/release-notes/rl-2611.section.md    |  6 ++++++
 nixos/modules/services/misc/aurral.nix         | 18 ++++++++++--------
 nixos/tests/aurral.nix                         |  2 +-
 pkgs/by-name/au/aurral/package.nix             | 16 ++++++++++++----
 4 files changed, 29 insertions(+), 13 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index fbe2ccd028a3..f9ccb60143ba 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -259,6 +259,12 @@
   Garmin changed its authentication flow, breaking new logins, and [upstream no longer maintains Garth](https://github.com/matin/garth#readme).
   Existing sessions can continue to work until their tokens expire.
 
+- Aurral upgrades from 2.x to 3.0.1.
+  Before upgrading, run Aurral 2.13.0 against the existing data directory and wait for its database migrations to finish.
+  On NixOS 26.05, use `services.aurral.package = pkgs.aurral_213;` after updating to a revision that provides `aurral_213`.
+  If you use `AUTH_PASSWORD`, create an administrator account in the web interface before upgrading; Aurral 3 no longer reads `AUTH_USER` or `AUTH_PASSWORD`.
+  Read the [upstream upgrade notes](https://github.com/lklynet/aurral/releases/tag/v3.0.0) for other breaking changes.
+
 - `easytier` has been updated to 2.7.0 and is stricter about its configuration:
 
   - [`services.easytier.instances.<name>.configServer`](#opt-services.easytier.instances._name_.configServer)
diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
index 450dc67b4d92..1332c6a89ee4 100644
--- a/nixos/modules/services/misc/aurral.nix
+++ b/nixos/modules/services/misc/aurral.nix
@@ -6,11 +6,12 @@
 }:
 let
   cfg = config.services.aurral;
+  libraryFolder = cfg.environment.LIBRARY_FOLDER or (cfg.environment.DOWNLOAD_FOLDER or null);
 in
 {
   options = {
     services.aurral = {
-      enable = lib.mkEnableOption "Aurral is the Lidarr companion for self-hosted music discovery";
+      enable = lib.mkEnableOption "Aurral, a self-hosted music discovery, library management, and streaming service";
 
       package = lib.mkPackageOption pkgs "aurral" { };
 
@@ -18,8 +19,8 @@ in
         type = lib.types.listOf lib.types.externalPath;
         default = [ ];
         description = ''
-          Directories that Aurral needs access to. Other directories won't be visible by the app.
-          Environment variable `DOWNLOAD_FOLDER` is added automatically.
+          Additional directories to expose to Aurral.
+          The module also exposes the path in `LIBRARY_FOLDER`, falling back to the deprecated `DOWNLOAD_FOLDER`.
           See BindPaths in {manpage}`systemd.exec(5)`.
         '';
       };
@@ -66,7 +67,7 @@ in
         type = lib.types.attrsOf lib.types.str;
         default = { };
         example = {
-          DOWNLOAD_FOLDER = "/media/downloads";
+          LIBRARY_FOLDER = "/media/music";
           TRUST_PROXY = "true";
         };
         description = ''
@@ -99,7 +100,8 @@ in
 
       serviceConfig = {
         Type = "simple";
-        ExecStart = lib.getExe cfg.package;
+        # Reap orphaned plugin and download processes inside the private PID namespace.
+        ExecStart = "${lib.getExe pkgs.catatonit} -- ${lib.getExe cfg.package}";
         Restart = "always";
         User = cfg.user;
         Group = cfg.group;
@@ -112,7 +114,7 @@ in
           cfg.dataDir
         ]
         ++ (lib.map (x: "-" + x) cfg.directories)
-        ++ lib.optional (cfg.environment ? DOWNLOAD_FOLDER) cfg.environment.DOWNLOAD_FOLDER;
+        ++ lib.optional (libraryFolder != null) libraryFolder;
         BindReadOnlyPaths = [
           builtins.storeDir
           "${config.security.pki.caBundle}:/etc/ssl/certs/ca-certificates.crt"
@@ -158,8 +160,8 @@ in
       confinement.enable = true;
     };
 
-    systemd.tmpfiles.settings."10-aurral" = lib.mkIf (cfg.environment ? DOWNLOAD_FOLDER) {
-      ${cfg.environment.DOWNLOAD_FOLDER}.d = {
+    systemd.tmpfiles.settings."10-aurral" = lib.mkIf (libraryFolder != null) {
+      ${libraryFolder}.d = {
         inherit (cfg) user group;
         mode = "0770";
       };
diff --git a/nixos/tests/aurral.nix b/nixos/tests/aurral.nix
index b3cd79092899..d9495b15c7c0 100644
--- a/nixos/tests/aurral.nix
+++ b/nixos/tests/aurral.nix
@@ -12,7 +12,7 @@
         services.aurral = {
           enable = true;
           environment = {
-            DOWNLOAD_FOLDER = "/var/lib/aurral-downloads";
+            LIBRARY_FOLDER = "/var/lib/aurral-music";
           };
         };
       };
diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
index 2e32577561f4..3d04b1186426 100644
--- a/pkgs/by-name/au/aurral/package.nix
+++ b/pkgs/by-name/au/aurral/package.nix
@@ -8,6 +8,8 @@
   procps,
   fetchFromGitHub,
   gitMinimal,
+  patchelf,
+  cacert,
   nix-update-script,
   nodejs_26,
   sqlite,
@@ -31,7 +33,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "aurral";
-  version = "2.13.0";
+  version = "3.0.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -40,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lklynet";
     repo = "aurral";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-covP+bdzYNxAo+DFL2Ck2A3XCltsHz431PFdrs2cWO0=";
+    hash = "sha256-4F/bwmTYB1qC68VPiXh3tjLQdNNVwftpy05i7B8poTE=";
   };
 
   postPatch = relaxNodeVersion;
@@ -50,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit pnpm;
     postPatch = relaxNodeVersion;
     fetcherVersion = 5;
-    hash = "sha256-WdhVTDDuuwCjC6izOWb6g0bmIR8RNKHvlw8bK1NoZEE=";
+    hash = "sha256-o9BTUedHn9nuUPWaXTKSKa/pvEB7Pq2Fw8ehgi6h0RU=";
   };
 
   nativeBuildInputs = [
@@ -79,10 +81,16 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [
     ffmpeg
     gitMinimal
+    patchelf
     procps
   ];
   checkPhase = ''
     runHook preCheck
+    # The Hub tests start Cloudflare's prebuilt workerd to provide a local D1 database.
+    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
+      --set-rpath ${lib.makeLibraryPath [ stdenv.cc.libc ]} \
+      node_modules/.pnpm/@cloudflare+workerd-linux-*/node_modules/@cloudflare/workerd-linux-*/bin/workerd
+    export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
     # Test forks start background workers, so bound their concurrency as well.
     testWorkers=$((NIX_BUILD_CORES < 2 ? NIX_BUILD_CORES : 2))
     pnpm test --maxWorkers="$testWorkers"
@@ -150,7 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "Aurral is the Lidarr companion for self-hosted music discovery";
+    description = "Self-hosted music discovery, library management, and streaming";
     mainProgram = "aurral";
     homepage = "https://aurral.org";
     changelog = "https://github.com/lklynet/aurral/releases/tag/${finalAttrs.src.tag}";
