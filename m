From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixosTests.gpu-screen-recorder: init
Date: Thu, 29 Oct 2026 00:51:19 +0000
Message-ID: <580322.patch.820ce922055d@nixpkgs.nixlore.dev>
In-Reply-To: <580322@nixpkgs.nixlore.dev>
References: <580322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580322/commits/820ce922055d8fbbd97c61b9c2962c51c09e6671
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/gpu-screen-recorder.nix           | 72 +++++++++++++++++++
 .../gp/gpu-screen-recorder-gtk/package.nix    |  6 +-
 .../package.nix                               |  6 +-
 .../gp/gpu-screen-recorder-ui/package.nix     |  6 +-
 .../gp/gpu-screen-recorder/package.nix        |  6 +-
 6 files changed, 93 insertions(+), 4 deletions(-)
 create mode 100644 nixos/tests/gpu-screen-recorder.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2a8a0124cfad..b03195a646a7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -787,6 +787,7 @@ in
   gotosocial = runTest ./web-apps/gotosocial.nix;
   goupile = runTest ./web-apps/goupile;
   gpauth-tls = runTest ./gpauth-tls.nix;
+  gpu-screen-recorder = runTest ./gpu-screen-recorder.nix;
   grafana = import ./grafana {
     inherit runTest;
   };
diff --git a/nixos/tests/gpu-screen-recorder.nix b/nixos/tests/gpu-screen-recorder.nix
new file mode 100644
index 000000000000..ad61579593dd
--- /dev/null
+++ b/nixos/tests/gpu-screen-recorder.nix
@@ -0,0 +1,72 @@
+{ pkgs, lib, ... }:
+{
+  name = "gpu-screen-recorder";
+  meta.maintainers = with lib.maintainers; [ keenanweaver ];
+
+  enableOCR = true;
+
+  nodes.machine = {
+    imports = [
+      ./common/user-account.nix
+      ./common/x11.nix
+    ];
+
+    test-support.displayManager.auto.user = "alice";
+
+    programs.gpu-screen-recorder = {
+      ui.enable = true;
+      gtk.enable = true;
+    };
+
+    services.pipewire = {
+      enable = true;
+      pulse.enable = true;
+    };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      user = nodes.machine.users.users.alice;
+      asUser =
+        cmd: "su - ${user.name} -c 'DISPLAY=:0 XDG_RUNTIME_DIR=/run/user/${toString user.uid} ${cmd}'";
+    in
+    ''
+      machine.wait_for_x()
+
+      with subtest("setcap wrappers"):
+          machine.succeed("${lib.getExe' pkgs.libcap "getcap"} /run/wrappers/bin/gsr-kms-server | grep -q cap_sys_admin")
+          machine.succeed("${lib.getExe' pkgs.libcap "getcap"} /run/wrappers/bin/gsr-global-hotkeys | grep -q cap_setuid")
+
+      with subtest("gsr-global-hotkeys gets root through its wrapper"):
+          machine.fail("${asUser ''${lib.getExe' pkgs.gpu-screen-recorder-ui "gsr-global-hotkeys"} --set-led \"Scroll Lock\" on''}")
+          machine.fail("grep -q 1 /sys/class/leds/*::scrolllock/brightness")
+          machine.succeed("${asUser ''gsr-global-hotkeys --set-led \"Scroll Lock\" on''}")
+          machine.succeed("grep -q 1 /sys/class/leds/*::scrolllock/brightness")
+
+      with subtest("user service"):
+          machine.succeed("grep -q '^ExecStart=/nix/store/.*/bin/gpu-screen-recorder ' /etc/systemd/user/gpu-screen-recorder.service")
+
+      with subtest("frontends are installed"):
+          machine.succeed("${asUser "command -v gpu-screen-recorder gpu-screen-recorder-gtk gsr-ui gsr-notify gsr-ui-cli"}")
+
+      with subtest("audio devices and applications are listed"):
+          machine.wait_for_unit("pipewire-pulse.socket", "${user.name}")
+          machine.succeed("${asUser "gpu-screen-recorder --list-audio-devices"} | grep -q '^default_output|'")
+          machine.succeed("${asUser "gpu-screen-recorder --list-application-audio"}")
+
+      with subtest("dlopened libraries resolve through RUNPATH"):
+          machine.succeed("(${asUser "LD_DEBUG=libs gpu-screen-recorder --info 2>&1"} || true) | grep -q 'calling init: ${pkgs.libglvnd}/lib/libEGL.so.1'")
+          machine.succeed("(${asUser "LD_DEBUG=libs gsr-notify --text test --timeout 1 2>&1"} || true) | grep -q 'calling init: ${pkgs.libglvnd}/lib/libGL'")
+
+      with subtest("notification renders"):
+          machine.execute("${asUser ''gsr-notify --text \"Recording has started\" --timeout 60 >/dev/null 2>&1 &''}")
+          machine.wait_for_text("Recording has started")
+
+      with subtest("GTK frontend starts and runs gpu-screen-recorder"):
+          machine.execute("${asUser "gpu-screen-recorder-gtk >/dev/null 2>&1 &"}")
+          machine.wait_for_text("Failed to get OpenGL information")
+
+      # Actual recording is not tested, gsr refuses to run on llvmpipe
+    '';
+}
diff --git a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
index 606376bc4789..8246da746943 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
@@ -16,6 +16,7 @@
   makeWrapper,
   meson,
   ninja,
+  nixosTests,
   pkg-config,
   wayland,
   wrapGAppsHook3,
@@ -72,7 +73,10 @@ stdenv.mkDerivation (finalAttrs: {
     addDriverRunpath $out/bin/.gpu-screen-recorder-gtk-wrapped
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru = {
+    tests.nixos = nixosTests.gpu-screen-recorder;
+    updateScript = gitUpdater { };
+  };
 
   meta = {
     description = "GTK frontend for gpu-screen-recorder";
diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
index 2d54343f2dbd..8fbc6740a933 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
@@ -13,6 +13,7 @@
   makeWrapper,
   meson,
   ninja,
+  nixosTests,
   pango,
   pkg-config,
   wayland,
@@ -63,7 +64,10 @@ stdenv.mkDerivation (finalAttrs: {
     patchelf --add-rpath ${lib.makeLibraryPath [ libglvnd ]} $out/bin/.gsr-notify-wrapped
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru = {
+    tests.nixos = nixosTests.gpu-screen-recorder;
+    updateScript = gitUpdater { };
+  };
 
   meta = {
     description = "Notification in the style of ShadowPlay";
diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
index f8fefa37abc8..fda6469a8d19 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
@@ -25,6 +25,7 @@
   makeWrapper,
   meson,
   ninja,
+  nixosTests,
   pango,
   pkg-config,
   wayland,
@@ -103,7 +104,10 @@ stdenv.mkDerivation (finalAttrs: {
     patchelf --add-rpath ${lib.makeLibraryPath [ libglvnd ]} $out/bin/.gsr-ui-wrapped
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru = {
+    tests.nixos = nixosTests.gpu-screen-recorder;
+    updateScript = gitUpdater { };
+  };
 
   meta = {
     description = "Fullscreen overlay UI for GPU Screen Recorder in the style of ShadowPlay";
diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index 37cc564c99a7..26853ea6fb64 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -19,6 +19,7 @@
   makeWrapper,
   meson,
   ninja,
+  nixosTests,
   pipewire,
   pkg-config,
   versionCheckHook,
@@ -104,7 +105,10 @@ stdenv.mkDerivation (finalAttrs: {
     addDriverRunpath $out/bin/.wrapped/gpu-screen-recorder
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru = {
+    tests.nixos = nixosTests.gpu-screen-recorder;
+    updateScript = gitUpdater { };
+  };
 
   meta = {
     description = "Screen recorder that has minimal impact on system performance by recording a window using the GPU only";
