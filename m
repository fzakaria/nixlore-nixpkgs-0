From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch: preserve cores directory when closing content
Date: Sun, 15 Nov 2026 15:06:02 +0000
Message-ID: <588627.patch.0392168d484b@nixpkgs.nixlore.dev>
In-Reply-To: <588627@nixpkgs.nixlore.dev>
References: <588627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588627/commits/0392168d484b4c40556bcbba3e4d92f3f8db662d
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 nixos/tests/all-tests.nix                  |  1 +
 nixos/tests/retroarch-wrapper.nix          | 68 ++++++++++++++++++++++
 pkgs/by-name/re/retroarch-bare/package.nix |  9 ++-
 pkgs/by-name/re/retroarch-bare/wrapper.nix | 37 ++++++------
 4 files changed, 94 insertions(+), 21 deletions(-)
 create mode 100644 nixos/tests/retroarch-wrapper.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8bd5c75b63f1..c263cd4f202f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1621,6 +1621,7 @@ in
   restic = runTest ./restic.nix;
   restic-rest-server = runTest ./restic-rest-server.nix;
   retroarch = runTest ./retroarch.nix;
+  retroarch-wrapper = runTest ./retroarch-wrapper.nix;
   ringboard = runTest ./ringboard.nix;
   rke2 = import ./rancher {
     inherit lib pkgs;
diff --git a/nixos/tests/retroarch-wrapper.nix b/nixos/tests/retroarch-wrapper.nix
new file mode 100644
index 000000000000..3d3a35063e67
--- /dev/null
+++ b/nixos/tests/retroarch-wrapper.nix
@@ -0,0 +1,68 @@
+{ pkgs, ... }:
+
+let
+  package = pkgs.retroarch-bare.wrapper {
+    cores = [ pkgs.libretro.twenty-fortyeight ];
+    settings = {
+      rgui_config_directory = "/tmp/overrides";
+      video_driver = "sdl2";
+      input_driver = "sdl2";
+      audio_driver = "null";
+      microphone_enable = "false";
+      menu_driver = "rgui";
+      menu_show_start_screen = "false";
+      video_fullscreen = "false";
+      video_windowed_scale = "1";
+      video_vsync = "false";
+      pause_nonactive = "false";
+      input_close_content = "q";
+      quit_press_twice = "false";
+      core_info_cache_enable = "false";
+      config_save_on_exit = "true";
+    };
+  };
+  config = pkgs.writeText "retroarch-test.cfg" ''
+    libretro_directory = "/tmp/old-cores"
+  '';
+  override = pkgs.writeText "2048.cfg" ''
+    system_directory = "/tmp/override-system"
+  '';
+in
+{
+  name = "retroarch-wrapper";
+  meta.maintainers = pkgs.lib.teams.libretro.members;
+
+  nodes.machine.imports = [ ./common/x11.nix ];
+
+  testScript = ''
+    from datetime import timedelta
+
+    machine.wait_for_x()
+    machine.succeed("mkdir -p /tmp/old-cores /tmp/overrides/2048")
+
+    machine.succeed("cp ${config} /tmp/retroarch.cfg; chmod u+w /tmp/retroarch.cfg")
+    machine.succeed("cp ${override} /tmp/overrides/2048/2048.cfg")
+    machine.execute(
+        "SDL_RENDER_DRIVER=software QT_QPA_PLATFORM=offscreen "
+        "${package}/bin/retroarch -v -c /tmp/retroarch.cfg "
+        "-L ${package}/lib/retroarch/cores/2048_libretro.so "
+        "> /tmp/retroarch.log 2>&1 &"
+    )
+    machine.wait_for_window("RetroArch")
+    machine.wait_until_succeeds("grep -q 'SET_SUPPORT_NO_GAME: yes' /tmp/retroarch.log")
+    # Allow RetroArch's startup input-release gate to clear.
+    machine.sleep(duration=timedelta(seconds=1))
+    machine.send_key("q")
+    machine.wait_until_succeeds(
+        "grep -q 'starting dummy core' /tmp/retroarch.log", timeout=timedelta(seconds=30)
+    )
+    machine.succeed("grep -q 'Core-specific overrides found' /tmp/retroarch.log")
+    machine.succeed("grep -q 'original configuration restored' /tmp/retroarch.log")
+    machine.screenshot("closed-content")
+    machine.succeed("pkill -TERM retroarch")
+    machine.wait_until_fails("pgrep retroarch")
+    machine.succeed(
+        "grep -Fx 'libretro_directory = \"${package}/lib/retroarch/cores\"' /tmp/retroarch.cfg"
+    )
+  '';
+}
diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index c0d8d7442a8c..87a2ea1dbb7a 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -44,8 +44,8 @@
   retroarch-assets,
   retroarch-bare,
   retroarch-joypad-autoconfig,
-  writeText,
   symlinkJoin,
+  writeText,
   # params
   enableNvidiaCgToolkit ? false,
   withGamemode ? stdenv.hostPlatform.isLinux,
@@ -150,7 +150,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    tests = nixosTests.retroarch;
+    tests = {
+      inherit (nixosTests) retroarch;
+      wrapper = nixosTests.retroarch-wrapper;
+    };
     updateScript = gitUpdater {
       rev-prefix = "v";
     };
@@ -165,8 +168,8 @@ stdenv.mkDerivation (finalAttrs: {
           libretro
           makeBinaryWrapper
           retroarch-bare
-          writeText
           symlinkJoin
+          writeText
           cores
           ;
         settings = {
diff --git a/pkgs/by-name/re/retroarch-bare/wrapper.nix b/pkgs/by-name/re/retroarch-bare/wrapper.nix
index 09337349dac7..b430db0ccf71 100644
--- a/pkgs/by-name/re/retroarch-bare/wrapper.nix
+++ b/pkgs/by-name/re/retroarch-bare/wrapper.nix
@@ -3,31 +3,27 @@
   libretro,
   makeBinaryWrapper,
   retroarch-bare,
-  writeText,
   symlinkJoin,
+  writeText,
   cores ? [ ],
   settings ? { },
 }:
 
 let
-  settingsPath = writeText "declarative-retroarch.cfg" (
-    lib.concatStringsSep "\n" (lib.mapAttrsToList (n: v: "${n} = \"${v}\"") settings)
-  );
-
   # All cores should be located in the same path after symlinkJoin,
   # but let's be safe here
   coresPath = lib.lists.unique (map (c: c.libretroCore) cores);
-  wrapperArgs = lib.strings.escapeShellArgs (
-    (lib.lists.flatten (
-      map (p: [
-        "--add-flags"
-        "-L ${placeholder "out" + p}"
-      ]) coresPath
-    ))
-    ++ [
-      "--add-flags"
-      "--appendconfig=${settingsPath}"
-    ]
+  declarativeSettings =
+    lib.optionalAttrs (coresPath != [ ]) {
+      libretro_directory = "@retroarch@" + lib.last coresPath;
+    }
+    // settings;
+  settingsPath = writeText "declarative-retroarch.cfg" (
+    lib.generators.toKeyValue {
+      mkKeyValue = lib.generators.mkKeyValueDefault {
+        mkValueString = v: ''"${v}"'';
+      } " = ";
+    } declarativeSettings
   );
 in
 symlinkJoin {
@@ -48,8 +44,13 @@ symlinkJoin {
     # remove core specific binaries
     find $out/bin -name 'retroarch-*' -type l -delete
 
-    # wrap binary to load cores from the proper location(s)
-    wrapProgram $out/bin/retroarch ${wrapperArgs}
+    # Unlike -L <directory>, appended settings survive configuration reloads
+    # when closing content or unloading core/game overrides.
+    mkdir -p $out/share/retroarch
+    substitute ${settingsPath} $out/share/retroarch/declarative-retroarch.cfg \
+      --subst-var-by retroarch "$out"
+    wrapProgram $out/bin/retroarch \
+      --add-flags "--appendconfig=$out/share/retroarch/declarative-retroarch.cfg"
   '';
 
   meta = {
