From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chipass: init at 2026.09.0
Date: Sun, 20 Sep 2026 10:12:03 +0000
Message-ID: <565190.patch.33836810328d@nixpkgs.nixlore.dev>
In-Reply-To: <565190@nixpkgs.nixlore.dev>
References: <565190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565190/commits/33836810328d4821580849482f8485787455d71b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f749a63f193944a93ba100014b0b4d8b18706a0e)
---
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/chipass.nix                       |  93 ++++++++++
 .../chromium-native-messaging-host.json       |  11 ++
 .../firefox-native-messaging-host.json        |   9 +
 pkgs/by-name/ch/chipass/package.nix           | 170 ++++++++++++++++++
 5 files changed, 284 insertions(+)
 create mode 100644 nixos/tests/chipass.nix
 create mode 100644 pkgs/by-name/ch/chipass/chromium-native-messaging-host.json
 create mode 100644 pkgs/by-name/ch/chipass/firefox-native-messaging-host.json
 create mode 100644 pkgs/by-name/ch/chipass/package.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 83fc4b0c55aa..8e5e3fc66417 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -361,6 +361,7 @@ in
   cgit = runTest ./cgit.nix;
   charliecloud = runTest ./charliecloud.nix;
   chhoto-url = runTest ./chhoto-url.nix;
+  chipass = runTest ./chipass.nix;
   chromadb = runTest ./chromadb.nix;
   chromium = (handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./chromium.nix { }).stable or { };
   chrony = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./chrony.nix;
diff --git a/nixos/tests/chipass.nix b/nixos/tests/chipass.nix
new file mode 100644
index 000000000000..e3e58b159e1a
--- /dev/null
+++ b/nixos/tests/chipass.nix
@@ -0,0 +1,93 @@
+{ pkgs, ... }:
+
+{
+  name = "chipass";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ provokateurin ];
+    timeout = 1800;
+  };
+
+  nodes.machine =
+    { ... }:
+
+    {
+      imports = [
+        ./common/user-account.nix
+        ./common/x11.nix
+      ];
+
+      services.xserver.enable = true;
+      programs.dconf.enable = true;
+
+      # for better OCR
+      environment.etc."icewm/prefoverride".text = ''
+        ColorActiveTitleBar = "rgb:FF/FF/FF"
+      '';
+
+      # Regression test for https://github.com/NixOS/nixpkgs/issues/163482
+      qt = {
+        enable = true;
+        platformTheme = "gnome";
+        style = "adwaita-dark";
+      };
+
+      test-support.displayManager.auto.user = "alice";
+      environment.systemPackages = with pkgs; [
+        chipass
+        xdotool
+      ];
+    };
+
+  enableOCR = true;
+
+  testScript =
+    { nodes, ... }:
+    let
+      aliceDo = cmd: ''machine.succeed("su - alice -c '${cmd}' >&2 &");'';
+    in
+    ''
+      with subtest("Ensure X starts"):
+          start_all()
+          machine.wait_for_x()
+
+      with subtest("Can create database and entry with CLI"):
+          ${aliceDo "ChiPass-cli db-create --set-key-file foo.keyfile foo.kdbx"}
+          ${aliceDo "ChiPass-cli add --no-password -k foo.keyfile foo.kdbx bar"}
+
+      with subtest("Ensure ChiPass starts"):
+          # start ChiPass window
+          ${aliceDo "ChiPass >&2 &"}
+
+          machine.wait_for_text("ChiPass ${pkgs.chipass.version}")
+          machine.screenshot("ChiPass")
+
+      with subtest("Can open existing database"):
+          machine.send_key("ctrl-o")
+          machine.sleep(5)
+          # Regression #163482: chipass did not crash
+          machine.succeed("ps -e | grep ChiPass")
+          machine.wait_for_text("Open database")
+          machine.send_key("ret")
+
+          # Wait for the enter password screen to appear.
+          machine.wait_for_text("/home/alice/foo.kdbx")
+
+          # Click on "I have key file" button to open keyfile dialog
+          machine.send_key("tab")
+          machine.send_key("tab")
+          machine.send_key("tab")
+          machine.send_key("ret")
+
+          # Select keyfile
+          machine.wait_for_text("Select key file")
+          machine.send_chars("/home/alice/foo.keyfile")
+          machine.send_key("ret")
+
+          # Open database
+          machine.wait_for_text("foo.kdbx \\[Locked] - ChiPass")
+          machine.send_key("ret")
+
+          # Database is unlocked (doesn't have "[Locked]" in the title anymore)
+          machine.wait_for_text("foo.kdbx - ChiPass")
+    '';
+}
diff --git a/pkgs/by-name/ch/chipass/chromium-native-messaging-host.json b/pkgs/by-name/ch/chipass/chromium-native-messaging-host.json
new file mode 100644
index 000000000000..cee1cedd0754
--- /dev/null
+++ b/pkgs/by-name/ch/chipass/chromium-native-messaging-host.json
@@ -0,0 +1,11 @@
+{
+    "name": "org.keepassxc.keepassxc_browser",
+    "description": "ChiPass integration with native messaging support",
+    "path": "@out@/bin/ChiPass-proxy",
+    "type": "stdio",
+    "allowed_origins": [
+        "chrome-extension://iopaggbpplllidnfmcghoonnokmjoicf/",
+        "chrome-extension://oboonakemofpalcgghocfoadofidjkkk/",
+        "chrome-extension://pdffhmdngciaglkoonimfcmckehcpafo/"
+    ]
+}
diff --git a/pkgs/by-name/ch/chipass/firefox-native-messaging-host.json b/pkgs/by-name/ch/chipass/firefox-native-messaging-host.json
new file mode 100644
index 000000000000..d3afc442dd8a
--- /dev/null
+++ b/pkgs/by-name/ch/chipass/firefox-native-messaging-host.json
@@ -0,0 +1,9 @@
+{
+    "name": "org.keepassxc.keepassxc_browser",
+    "description": "ChiPass integration with native messaging support",
+    "path": "@out@/bin/ChiPass-proxy",
+    "type": "stdio",
+    "allowed_extensions": [
+        "keepassxc-browser@keepassxc.org"
+    ]
+}
diff --git a/pkgs/by-name/ch/chipass/package.nix b/pkgs/by-name/ch/chipass/package.nix
new file mode 100644
index 000000000000..aa428b7f09c9
--- /dev/null
+++ b/pkgs/by-name/ch/chipass/package.nix
@@ -0,0 +1,170 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+
+  appstream,
+  asciidoctor,
+  botan3,
+  cmake,
+  libargon2,
+  libusb1,
+  libxtst,
+  minizip,
+  nix-update-script,
+  pcsclite,
+  pkg-config,
+  qrencode,
+  qt6Packages,
+  readline,
+  wrapGAppsHook3,
+  zlib,
+  zxcvbn-c,
+
+  withChiPassBrowser ? true,
+  withChiPassBrowserPasskeys ? true,
+  withChiPassFDOSecrets ? true,
+  withChiPassKeeShare ? true,
+  withChiPassNetworking ? true,
+  withChiPassSSHAgent ? true,
+  withChiPassX11 ? true,
+  withChiPassYubiKey ? true,
+
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "chipass";
+  version = "2026.09.0";
+
+  src = fetchFromCodeberg {
+    owner = "ChiPass";
+    repo = "ChiPass";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6nA7NziEgiQolhx5cGdyZZTJ5JcKWz9WQOiJ3JiZ6UQ=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-old-style-cast"
+      "-Wno-error"
+      "-D__BIG_ENDIAN__=${if stdenv.hostPlatform.isBigEndian then "1" else "0"}"
+    ];
+  };
+
+  # Upstream develops against a build of PCSC from Xcode.
+  # The types are incompatible with nixpkgs pcsclite.
+  # https://github.com/NixOS/nixpkgs/issues/520227
+  postPatch = ''
+    substituteInPlace src/keys/drivers/YubiKeyInterfacePCSC.cpp \
+      --replace-fail "typedef uint32_t RETVAL;" "typedef int32_t RETVAL;"
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CHIPASS_BUILD_TYPE" "Release")
+    (lib.cmakeBool "CHIPASS_WITH_GUI_TESTS" true)
+    (lib.cmakeBool "CHIPASS_WITH_UPDATE_CHECK" false)
+    (lib.cmakeOptionType "list" "CHIPASS_DESKTOP_TYPES" (
+      lib.concatStringsSep ";" ([ "Wayland" ] ++ lib.optional withChiPassX11 "X11")
+    ))
+    (lib.cmakeBool "CHIPASS_WITH_BROWSER" withChiPassBrowser)
+    (lib.cmakeBool "CHIPASS_WITH_BROWSER_PASSKEYS" withChiPassBrowserPasskeys)
+    (lib.cmakeBool "CHIPASS_WITH_KEESHARE" withChiPassKeeShare)
+    (lib.cmakeBool "CHIPASS_WITH_NETWORKING" withChiPassNetworking)
+    (lib.cmakeBool "CHIPASS_WITH_SSHAGENT" withChiPassSSHAgent)
+    (lib.cmakeBool "CHIPASS_WITH_FDOSECRETS" withChiPassFDOSecrets)
+    (lib.cmakeBool "CHIPASS_WITH_YUBIKEY" withChiPassYubiKey)
+  ];
+
+  doCheck = true;
+  checkPhase =
+    let
+      disabledTests = lib.concatStringsSep "|" [
+        # flaky
+        "cli"
+        "gui"
+        "guipixmaps"
+        "guibrowser"
+        "guifdosecrets"
+      ];
+    in
+    ''
+      runHook preCheck
+
+      export LC_ALL="en_US.UTF-8"
+      export QT_QPA_PLATFORM=offscreen
+      export QT_PLUGIN_PATH="${qt6Packages.qtbase}/${qt6Packages.qtbase.qtPluginPrefix}"
+
+      make test ARGS+="-E '${disabledTests}' --output-on-failure"
+
+      runHook postCheck
+    '';
+
+  nativeBuildInputs = [
+    appstream
+    asciidoctor
+    cmake
+    pkg-config
+    qt6Packages.qttools
+    qt6Packages.wrapQtAppsHook
+    wrapGAppsHook3
+  ];
+
+  dontWrapGApps = true;
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  postInstall = (
+    # See https://github.com/keepassxreboot/keepassxc/blob/cd7a53abbbb81e468efb33eb56eefc12739969b8/src/browser/NativeMessageInstaller.cpp#L317
+    # See https://github.com/keepassxreboot/keepassxc/blob/cd7a53abbbb81e468efb33eb56eefc12739969b8/utils/keepassxc-snap-helper.sh#L48-L58
+    lib.optionalString withChiPassBrowser ''
+      mkdir -p "$out/lib/mozilla/native-messaging-hosts"
+      substituteAll "${./firefox-native-messaging-host.json}" "$out/lib/mozilla/native-messaging-hosts/org.keepassxc.keepassxc_browser.json"
+
+      mkdir -p "$out/etc/chromium/native-messaging-hosts"
+      substituteAll "${./chromium-native-messaging-host.json}" "$out/etc/chromium/native-messaging-hosts/org.keepassxc.keepassxc_browser.json"
+    ''
+  );
+
+  buildInputs = [
+    botan3
+    libargon2
+    libusb1
+    libxtst
+    minizip
+    pcsclite
+    qrencode
+    qt6Packages.qt5compat
+    qt6Packages.qtbase
+    qt6Packages.qtsvg
+    readline
+    zlib
+    zxcvbn-c
+  ];
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) chipass;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "A cross-platform password manager for people with extremely high demands on secure personal data management";
+    longDescription = ''
+      ChiPass is a modern, secure, and open-source password manager that stores and manages your most sensitive information. You can run ChiPass on Windows, macOS, and Linux systems. ChiPass is for people with extremely high demands of secure personal data management. It saves many different types of information, such as usernames, passwords, URLs, attachments, and notes in an offline, encrypted file that can be stored in any location, including private and public cloud solutions. For easy identification and management, user-defined titles and icons can be specified for entries. In addition, entries are sorted into customizable groups. An integrated search function allows you to use advanced patterns to easily find any entry in your database. A customizable, fast, and easy-to-use password generator utility allows you to create passwords with any combination of characters or easy to remember passphrases.
+    '';
+    homepage = "https://chipass.org";
+    changelog = "https://codeberg.org/ChiPass/ChiPass/src/tag/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "ChiPass";
+    maintainers = with lib.maintainers; [
+      provokateurin
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
