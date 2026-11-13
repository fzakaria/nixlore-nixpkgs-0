From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gliff: init at 0.4.3
Date: Fri, 13 Nov 2026 11:59:15 +0000
Message-ID: <587633.patch.cd0075e03271@nixpkgs.nixlore.dev>
In-Reply-To: <587633@nixpkgs.nixlore.dev>
References: <587633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587633/commits/cd0075e03271b0ac74ebe607ba36a34fcddfd1d4
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gliff is a high-performance desktop streaming client and server for Hyprland
and Wayland compositors with hardware-accelerated video encoding and low latency.

Assisted-by: Gemini CLI (gemini-3.8-flash)
Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/gl/gliff/package.nix | 102 ++++++++++++++++++++++++++++++
 1 file changed, 102 insertions(+)
 create mode 100644 pkgs/by-name/gl/gliff/package.nix

diff --git a/pkgs/by-name/gl/gliff/package.nix b/pkgs/by-name/gl/gliff/package.nix
new file mode 100644
index 000000000000..ca8b313d7c14
--- /dev/null
+++ b/pkgs/by-name/gl/gliff/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  nasm,
+  patchelf,
+  wrapGAppsHook4,
+  gtk4,
+  libadwaita,
+  dbus,
+  libdrm,
+  libgbm,
+  libva,
+  libxkbcommon,
+  wayland,
+  vulkan-loader,
+  openssh,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gliff";
+  version = "0.4.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "omacom";
+    repo = "gliff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0QOfYXBi93o56V0pOuYo+isigNNy0MY4e3GYtlvd8rM=";
+  };
+
+  cargoHash = "sha256-bkdj9F+0KAZ4JdKIgP38WbExXuu/ZVDzn6jjziocP0U=";
+
+  nativeBuildInputs = [
+    pkg-config
+    nasm
+    patchelf
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    dbus
+    libdrm
+    libgbm
+    libva
+    libxkbcommon
+    wayland
+  ];
+
+  # The server is invoked per connection over SSH, not as a resident service.
+  # Omarchy's remote-session probe uses pgrep -x gliff-server. Wrapping the
+  # server would rename its ELF to .gliff-server-wrapped and hide it from
+  # that probe, so only the GTK client gets the application wrapper.
+  dontWrapGApps = true;
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
+      --prefix PATH : ${lib.makeBinPath [ openssh ]}
+    )
+  '';
+
+  postInstall = ''
+    install -Dm644 pkgbuild/gliff.desktop "$out/share/applications/gliff.desktop"
+    install -Dm644 pkgbuild/gliff.svg "$out/share/icons/hicolor/scalable/apps/gliff.svg"
+    install -Dm644 LICENSE "$out/share/licenses/gliff/LICENSE"
+    install -Dm644 NOTICE "$out/share/licenses/gliff/NOTICE"
+    install -Dm644 README.md "$out/share/doc/gliff/README.md"
+    install -Dm644 docs/hardware-quirks.md "$out/share/doc/gliff/hardware-quirks.md"
+  '';
+
+  postFixup = ''
+    wrapGApp "$out/bin/gliff"
+    for program in gliff-server gliff-probe; do
+      patchelf --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]} "$out/bin/$program"
+    done
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Remote desktop client and server for Hyprland over SSH";
+    homepage = "https://github.com/omacom/gliff";
+    changelog = "https://github.com/omacom/gliff/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      mit
+      bsd2
+    ];
+    maintainers = with lib.maintainers; [ kleinbem ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "gliff";
+  };
+})
