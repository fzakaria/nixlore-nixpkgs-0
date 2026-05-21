From: "Proteus Qian" <sudaku233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nuclear: 1.37.3 -> 1.39.1
Date: Thu, 21 May 2026 17:57:43 +0000
Message-ID: <522744.patch.bbe8069b86fd@nixpkgs.nixlore.dev>
In-Reply-To: <522744@nixpkgs.nixlore.dev>
References: <522744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522744/commits/bbe8069b86fd430927799fc2f30c8803db278d79
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Proteus Qian <sudaku233@outlook.com>
---
 nixos/tests/all-tests.nix           |  40 ++++++---
 nixos/tests/nuclear.nix             |   6 +-
 pkgs/by-name/nu/nuclear/package.nix | 131 +++++++++++++++-------------
 3 files changed, 101 insertions(+), 76 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1b41d672a066..35e0c72005df 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -25,14 +25,18 @@ let
     recurseIntoAttrs
     ;
 
-  callSupportedTest = test: if meta.availableOn pkgs.stdenv.hostPlatform test then callTest test else { };
+  callSupportedTest =
+    test: if meta.availableOn pkgs.stdenv.hostPlatform test then callTest test else { };
 
   # TODO: remove when handleTest is gone (make sure nixosTests and nixos/release.nix#tests are unaffected)
   # TODO: when removing, also deprecate `test` attribute in ../lib/testing/run.nix
   discoverTests =
     val:
     if isAttrs val then
-      if (val ? test) then callSupportedTest val else mapAttrs (n: s: if n == "passthru" then s else discoverTests s) val
+      if (val ? test) then
+        callSupportedTest val
+      else
+        mapAttrs (n: s: if n == "passthru" then s else discoverTests s) val
     else if isFunction val then
       # Tests based on make-test-python.nix will return the second lambda
       # in that file, which are then forwarded to the test definition
@@ -203,7 +207,9 @@ in
     driver-timeout =
       pkgs.runCommand "ensure-timeout-induced-failure"
         {
-          failed = pkgs.testers.testBuildFailure ((runTest ./nixos-test-driver/timeout.nix).config.rawTestDerivation);
+          failed = pkgs.testers.testBuildFailure (
+            (runTest ./nixos-test-driver/timeout.nix).config.rawTestDerivation
+          );
         }
         ''
           grep -F "timeout reached; test terminating" $failed/testBuildFailure.log
@@ -396,7 +402,9 @@ in
     _module.args.getPackage = pkgs: pkgs.cassandra;
   };
   centrifugo = runTest ./centrifugo.nix;
-  ceph-multi-node-bluestore = runTestOn [ "aarch64-linux" "x86_64-linux" ] (import ./ceph-multi-node-bluestore.nix { });
+  ceph-multi-node-bluestore = runTestOn [ "aarch64-linux" "x86_64-linux" ] (
+    import ./ceph-multi-node-bluestore.nix { }
+  );
   ceph-multi-node-bluestore-cephfs = runTestOn [ "aarch64-linux" "x86_64-linux" ] (
     import ./ceph-multi-node-bluestore.nix { withCephfs = true; }
   );
@@ -1274,10 +1282,12 @@ in
     imports = [ ./nixos-rebuild-target-host-interrupted.nix ];
   };
   nixpkgs = pkgs.callPackage ../modules/misc/nixpkgs/test.nix { inherit evalMinimalConfig; };
-  nixpkgs-config-allow-unfree = pkgs.callPackage ../modules/misc/nixpkgs/test-nixpkgs-config-allow-unfree.nix {
-    inherit evalMinimalConfig;
-  };
-  nixpkgs-config-allow-unfree-packages-and-predicate = pkgs.callPackage ../../pkgs/stdenv/generic/check-meta-test.nix { };
+  nixpkgs-config-allow-unfree =
+    pkgs.callPackage ../modules/misc/nixpkgs/test-nixpkgs-config-allow-unfree.nix
+      { inherit evalMinimalConfig; };
+  nixpkgs-config-allow-unfree-packages-and-predicate =
+    pkgs.callPackage ../../pkgs/stdenv/generic/check-meta-test.nix
+      { };
   nixseparatedebuginfod2 = runTest ./nixseparatedebuginfod2.nix;
   nmtrust = runTest ./nmtrust.nix;
   node-red = runTest ./node-red.nix;
@@ -1374,8 +1384,10 @@ in
   opensmtpd-rspamd = handleTest ./opensmtpd-rspamd.nix { };
   opensnitch = runTest ./opensnitch.nix;
   openssh = runTest ./openssh.nix;
-  openstack-image-metadata = (handleTestOn [ "x86_64-linux" ] ./openstack-image.nix { }).metadata or { };
-  openstack-image-userdata = (handleTestOn [ "x86_64-linux" ] ./openstack-image.nix { }).userdata or { };
+  openstack-image-metadata =
+    (handleTestOn [ "x86_64-linux" ] ./openstack-image.nix { }).metadata or { };
+  openstack-image-userdata =
+    (handleTestOn [ "x86_64-linux" ] ./openstack-image.nix { }).userdata or { };
   opentabletdriver = runTest ./opentabletdriver.nix;
   opentelemetry-collector = runTest ./opentelemetry-collector.nix;
   opentelemetry-collector-validate = pkgs.callPackage ./opentelemetry-collector-validate.nix {
@@ -1487,7 +1499,9 @@ in
   portunus = runTest ./portunus.nix;
   porxie = runTest ./porxie.nix;
   postfix = handleTest ./postfix.nix { };
-  postfix-raise-smtpd-tls-security-level = handleTest ./postfix-raise-smtpd-tls-security-level.nix { };
+  postfix-raise-smtpd-tls-security-level =
+    handleTest ./postfix-raise-smtpd-tls-security-level.nix
+      { };
   postfix-tlspol = runTest ./postfix-tlspol.nix;
   postgres-websockets = runTest ./postgres-websockets.nix;
   postgresql = import ./postgresql {
@@ -1820,7 +1834,9 @@ in
   systemd-networkd-bridge = runTest ./systemd-networkd-bridge.nix;
   systemd-networkd-dhcpserver = runTest ./systemd-networkd-dhcpserver.nix;
   systemd-networkd-dhcpserver-static-leases = runTest ./systemd-networkd-dhcpserver-static-leases.nix;
-  systemd-networkd-ipv6-prefix-delegation = handleTest ./systemd-networkd-ipv6-prefix-delegation.nix { };
+  systemd-networkd-ipv6-prefix-delegation =
+    handleTest ./systemd-networkd-ipv6-prefix-delegation.nix
+      { };
   systemd-networkd-vrf = runTest ./systemd-networkd-vrf.nix;
   systemd-no-tainted = runTest ./systemd-no-tainted.nix;
   systemd-nspawn = runTest ./systemd-nspawn.nix;
diff --git a/nixos/tests/nuclear.nix b/nixos/tests/nuclear.nix
index 82f35a698330..50eb7560a6ef 100644
--- a/nixos/tests/nuclear.nix
+++ b/nixos/tests/nuclear.nix
@@ -12,6 +12,8 @@
       services.cage.program = "${lib.getExe pkgs.nuclear}";
 
       environment.variables = {
+        # We scale nuclear to help OCR find the small semver dot.
+        GDK_DPI_SCALE = 2;
         GDK_BACKEND = "x11"; # UI is severely broken on VM's wayland
         # GDK_BACKEND = "wayland";
         # DISPLAY = "do not use";
@@ -30,14 +32,12 @@
         # (e.g., nuclear-music-player)
         machine.succeed('pgrep -f nuclear')
 
-    start_all()
-
     machine.wait_for_unit('graphical.target')
 
     nuclear_running.wait()
     with nuclear_running:
         with subtest("Check dashboard"):
-            machine.wait_for_text('Welcome to Nuclear')
+            machine.wait_for_text('Welcome')
             machine.screenshot('nuclear_ui_loaded')
 
         with subtest("Check version"):
diff --git a/pkgs/by-name/nu/nuclear/package.nix b/pkgs/by-name/nu/nuclear/package.nix
index 4f4d74749c81..2c4cd8d91871 100644
--- a/pkgs/by-name/nu/nuclear/package.nix
+++ b/pkgs/by-name/nu/nuclear/package.nix
@@ -21,74 +21,83 @@
   # Darwin Dependents
   darwin,
 }:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "nuclear";
-  version = "1.37.3";
+rustPlatform.buildRustPackage (
+  finalAttrs:
+  let
+    version = "1.39.1";
+  in
+  {
+    pname = "nuclear";
+    inherit version;
 
-  src = fetchFromGitHub {
-    owner = "nukeop";
-    repo = "nuclear";
-    tag = "player@1.37.3";
-    hash = "sha256-Ada86CXCrkIaEUKsCrBeji8Su5Bbl1a/ENghO5OJPZc=";
-  };
+    __structuredAttrs = true;
 
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs)
-      pname
-      version
-      src
-      patches
-      ;
-    pnpm = pnpm_10;
-    fetcherVersion = 3;
-    hash = "sha256-TeoNYkP6rUfqxtnklcl8wLODesbv1kasKviTspVKKWU=";
-  };
+    src = fetchFromGitHub {
+      owner = "nukeop";
+      repo = "nuclear";
+      tag = "player@${version}";
+      hash = "sha256-s1D394YRB3sl4q9mqm4gOn4KlPUcQcbNd/XQAvI/xV4=";
+    };
 
-  cargoRoot = "packages/player/src-tauri";
+    pnpmDeps = fetchPnpmDeps {
+      inherit (finalAttrs)
+        pname
+        version
+        src
+        patches
+        ;
+      pnpm = pnpm_10;
+      fetcherVersion = 3;
+      hash = "sha256-nwqUTgcLxEq01Q2vEJNFxBTPH/vi3u+LKADrqE+9cXg=";
+    };
 
-  postPatch =
-    let
-      tauriConfJson = "${finalAttrs.cargoRoot}/tauri.conf.json";
-    in
-    ''
-      jq '.bundle.createUpdaterArtifacts = false' ${tauriConfJson} | sponge ${tauriConfJson}
-    ''
-    # Disable Tauri's built-in codesigning
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      jq '.bundle.macOS.signingIdentity = null' ${tauriConfJson} | sponge ${tauriConfJson}
-    '';
+    cargoRoot = "packages/player/src-tauri";
 
-  buildAndTestSubdir = finalAttrs.cargoRoot;
+    postPatch =
+      let
+        tauriConfJson = "${finalAttrs.cargoRoot}/tauri.conf.json";
+      in
+      ''
+        jq '.bundle.createUpdaterArtifacts = false' ${tauriConfJson} | sponge ${tauriConfJson}
+      ''
+      # Disable Tauri's built-in codesigning
+      + lib.optionalString stdenv.hostPlatform.isDarwin ''
+        jq '.bundle.macOS.signingIdentity = null' ${tauriConfJson} | sponge ${tauriConfJson}
+      '';
 
-  cargoHash = "sha256-bVioujpKUo3q3pNqFwgPRP+kFRZsNXxALDxXbpV0CjY=";
+    buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  tauriBuildFlags = [ "--verbose" ];
+    cargoHash = "sha256-GyuVVSBoANqJa+03IY3eOQYv0MiuyMeCXQ2f29lk/kk=";
 
-  nativeBuildInputs = [
-    cargo-tauri.hook
-    jq
-    moreutils
-    nodejs_22
-    pkg-config
-    pnpmConfigHook
-    pnpm_10
-    wrapGAppsHook4
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.autoSignDarwinBinariesHook ];
+    tauriBuildFlags = [ "--verbose" ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    glib-networking
-    openssl
-    webkitgtk_4_1
-  ];
+    nativeBuildInputs = [
+      cargo-tauri.hook
+      jq
+      moreutils
+      nodejs_22
+      pkg-config
+      pnpmConfigHook
+      pnpm_10
+      wrapGAppsHook4
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.autoSignDarwinBinariesHook ];
 
-  passthru.updateScript = nix-update-script { };
-  meta = {
-    description = "Streaming music player that finds free music for you";
-    homepage = "https://nuclear.js.org/";
-    license = lib.licenses.agpl3Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    mainProgram = "nuclear-music-player";
-  };
-})
+    buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+      glib-networking
+      openssl
+      webkitgtk_4_1
+    ];
+
+    passthru.updateScript = nix-update-script { };
+
+    meta = {
+      description = "Streaming music player that finds free music for you";
+      homepage = "https://nuclear.js.org/";
+      license = lib.licenses.agpl3Plus;
+      maintainers = [ ];
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
+      mainProgram = "nuclear-music-player";
+    };
+  }
+)
