From: "cakeforcat" <julia@cakeforcat.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ds4u: init at 0.1.1
Date: Mon, 27 Apr 2026 22:39:54 +0000
Message-ID: <514236.patch.7fd1d452c6be@nixpkgs.nixlore.dev>
In-Reply-To: <514236@nixpkgs.nixlore.dev>
References: <514236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514236/commits/7fd1d452c6beee131ba2ccf60e0af5bd783f5790
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/ds4u/package.nix | 108 +++++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/ds/ds4u/package.nix

diff --git a/pkgs/by-name/ds/ds4u/package.nix b/pkgs/by-name/ds/ds4u/package.nix
new file mode 100644
index 000000000000..2396f5a873fc
--- /dev/null
+++ b/pkgs/by-name/ds/ds4u/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  fetchFromGitea,
+  rustPlatform,
+  pkg-config,
+  systemd,
+  hidapi,
+  openssl,
+  libxkbcommon,
+  alsa-lib,
+  vulkan-loader,
+  wayland,
+  libx11,
+  libxcursor,
+  libxi,
+  copyDesktopItems,
+  makeDesktopItem,
+  autoPatchelfHook,
+  udevCheckHook,
+  writeText,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ds4u";
+  version = "0.1.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitea {
+    domain = "git.yokai.digital";
+    owner = "deadYokai";
+    repo = "ds4u";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-q8NbpFbrYMtE56CnnjScbMewHCTxaxMih8/I9dspb+o=";
+  };
+
+  cargoHash = "sha256-KjNHX3S+XFUsngX8Od3HtI0IvpAyMp5TB6TVkCkl8Gc=";
+
+  nativeBuildInputs = [
+    pkg-config
+    copyDesktopItems
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libxkbcommon
+    vulkan-loader
+    wayland
+    libx11
+    libxcursor
+    libxi
+    openssl
+    systemd
+    hidapi
+  ];
+
+  # autoPatchelfHook doesnt find these automatically using dlopen
+  appendRunpaths = [ (lib.makeLibraryPath finalAttrs.buildInputs) ];
+
+  udevRules = writeText "ds4u.rules" ''
+    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="054c", ATTRS{idProduct}=="0ce6", MODE="0664", GROUP="input", TAG+="uaccess"
+    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="054c", ATTRS{idProduct}=="0df2", MODE="0664", GROUP="input", TAG+="uaccess"
+  '';
+
+  preInstall = ''
+    # desktop icon install
+    install -Dm644 $src/assets/icon.svg $out/share/icons/hicolor/scalable/apps/ds4u.svg
+    # udev rules
+    install -Dm644 ${finalAttrs.udevRules} -D $out/lib/udev/rules.d/70-ds4u.rules
+  '';
+
+  nativeInstallCheckInputs = [ udevCheckHook ];
+  doInstallCheck = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ds4u";
+      desktopName = "DS4U";
+      comment = finalAttrs.meta.description;
+      exec = "ds4u";
+      icon = "ds4u";
+      terminal = false;
+      type = "Application";
+      categories = [
+        "Utility"
+        "Settings"
+        "Game"
+      ];
+      keywords = [
+        "controller"
+        "dualsense"
+        "ps5"
+        "gamepad"
+      ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "DualSense controller manager for Linux";
+    homepage = "https://git.yokai.digital/deadYokai/ds4u";
+    license = lib.licenses.mit;
+    mainProgram = "ds4u";
+    maintainers = with lib.maintainers; [ cakeforcat ];
+    platforms = lib.platforms.linux;
+  };
+})
