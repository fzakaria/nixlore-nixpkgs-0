From: "Nikita Pedorich" <pedorich.n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] playit: init at 2.1.0
Date: Sat, 14 Nov 2026 06:11:41 +0000
Message-ID: <587981.patch.3626a3728852@nixpkgs.nixlore.dev>
In-Reply-To: <587981@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981/commits/3626a37288523ac0c4deb238815e39bc35ff3472
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/playit/package.nix | 98 ++++++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/pl/playit/package.nix

diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
new file mode 100644
index 000000000000..4ee13fef2608
--- /dev/null
+++ b/pkgs/by-name/pl/playit/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  cacert,
+  copyDesktopItems,
+  libxcb,
+  libxkbcommon,
+  vulkan-loader,
+  wayland,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "playit";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "playit-cloud";
+    repo = "playit-agent";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6MOeXcgpbu72e9Banx/uPAXame9Vv4UA5S19Nq0Zaj8=";
+  };
+
+  cargoHash = "sha256-OYRF9ManXidmV3qntz0I3zTHb3W2obwLSydZ5MlytEU=";
+
+  cargoBuildFlags = [
+    "--workspace"
+    "--exclude"
+    "playitd-tray" # Only works on Windows and macOS
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    libxcb
+    libxkbcommon
+  ];
+
+  postFixup = ''
+    patchelf $out/bin/playit-gui --add-rpath ${
+      lib.makeLibraryPath [
+        vulkan-loader
+        wayland
+      ]
+    }
+  '';
+
+  doCheck = true;
+  doInstallCheck = true;
+
+  checkFlags = [
+    # Requires a routable outgoing IPv4 address
+    "--skip=network::udp::udp_clients::tests::each_flow_keeps_the_outgoing_address_that_was_current_when_it_opened"
+    "--skip=nethernet_with_signaling_"
+  ];
+
+  nativeCheckInputs = [
+    cacert
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "version";
+
+  preCheck = ''
+    # nixpkgs strips the binaries itself; the manifest's strip setting makes
+    # the build and check phases disagree, which causes a rebuild during the check phase.
+    export CARGO_PROFILE_RELEASE_STRIP=false
+  '';
+
+  desktopItems = [ "linux/gg.playit.gui.desktop" ];
+  postInstall = ''
+    for size in 32 48 64 128; do
+      install -Dm644 "linux/icons/gg.playit.gui-$size.png" \
+        "$out/share/icons/hicolor/''${size}x''${size}/apps/gg.playit.gui.png"
+    done
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    mainProgram = "playit-cli";
+    description = "Tool to expose game servers running on a local machine to the internet";
+    homepage = "https://github.com/playit-cloud/playit-agent";
+    changelog = "https://github.com/playit-cloud/playit-agent/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ pedorich-n ];
+    platforms = lib.platforms.linux;
+  };
+})
