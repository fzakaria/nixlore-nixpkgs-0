From: "Logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moxnotify: init at 0.1.0
Date: Sat, 04 Oct 2025 02:08:31 +0000
Message-ID: <448405.patch.39dafd799f38@nixpkgs.nixlore.dev>
In-Reply-To: <448405@nixpkgs.nixlore.dev>
References: <448405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448405/commits/39dafd799f38996f47927399c22e6be67ba1c3b5
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feature-rich hardware-accelerated keyboard driven Wayland notification daemon.

Supports VI bindings, per-notification config, FreeDesktop spec compliance,
hardware acceleration, sound support, and history.

The package builds both daemon and ctl binaries from the workspace,
installs them as moxnotify and moxctl respectively, and includes
the D-Bus service file for proper integration.

Tested with sandboxing enabled on x86_64-linux.
---
 pkgs/by-name/mo/moxnotify/package.nix | 104 ++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/mo/moxnotify/package.nix

diff --git a/pkgs/by-name/mo/moxnotify/package.nix b/pkgs/by-name/mo/moxnotify/package.nix
new file mode 100644
index 000000000000..01456d62d31e
--- /dev/null
+++ b/pkgs/by-name/mo/moxnotify/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  clang,
+  libclang,
+  makeWrapper,
+  lua5_4,
+  dbus,
+  wayland,
+  wayland-protocols,
+  pipewire,
+  vulkan-loader,
+  libxkbcommon,
+  libGL,
+  sqlite,
+  fontconfig,
+  freetype,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "moxnotify";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "mox-desktop";
+    repo = "moxnotify";
+    rev = "6726af08621072e0c95a147cf4ae63ea66c7e857";
+    hash = "sha256-tTgY/813WaW3K8QKbj6qwCVKOAA8zMqy97Q7Z5qA0JM=";
+  };
+
+  cargoHash = "sha256-o2YyPa7bX9585lsicJjhj1xJ1jMdU5mlxbEn/6zSy8U=";
+
+  nativeBuildInputs = [
+    pkg-config
+    clang
+    makeWrapper
+  ];
+
+  buildInputs = [
+    lua5_4
+    dbus
+    wayland
+    wayland-protocols
+    pipewire
+    vulkan-loader
+    libxkbcommon
+    libGL
+    sqlite
+    fontconfig
+    freetype
+    libclang.lib
+  ];
+
+  # Set LIBCLANG_PATH for bindgen
+  env.LIBCLANG_PATH = "${libclang.lib}/lib";
+
+  # Workspace members - build both daemon and ctl
+  cargoBuildFlags = [ "--workspace" ];
+  cargoTestFlags = [ "--workspace" ];
+
+  # Skip tests for now as they may require display/audio systems
+  doCheck = false;
+
+  # Install both binaries with proper names
+  postInstall = ''
+    # Rename binaries to have more descriptive names
+    mv $out/bin/daemon $out/bin/moxnotify
+    mv $out/bin/ctl $out/bin/moxctl
+
+    # Install D-Bus service file
+    mkdir -p $out/share/dbus-1/services
+    substitute ${src}/pl.mox.notify.service.in $out/share/dbus-1/services/pl.mox.notify.service \
+      --replace-fail "@bindir@" "$out/bin"
+  '';
+
+  # Wrap binaries with runtime dependencies for graphics libraries
+  postFixup = ''
+    wrapProgram $out/bin/moxnotify \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          vulkan-loader
+          libGL
+        ]
+      }
+    wrapProgram $out/bin/moxctl \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          vulkan-loader
+          libGL
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Feature-rich hardware-accelerated keyboard driven Wayland notification daemon";
+    homepage = "https://github.com/mox-desktop/moxnotify";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ logger ];
+    platforms = lib.platforms.linux; # Wayland-specific, Linux only
+    mainProgram = "moxnotify";
+  };
+}
