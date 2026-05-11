From: =?utf-8?q?=C3=81kos_Seres?= <seresakos2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ratty: init at 0.2.0
Date: Mon, 11 May 2026 20:30:26 +0000
Message-ID: <519145.patch.a6af10c76f28@nixpkgs.nixlore.dev>
In-Reply-To: <519145@nixpkgs.nixlore.dev>
References: <519145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519145/commits/a6af10c76f28ec08b8539a209909996129fd64f7
X-GitHub-Login: AkosSeres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ratty/package.nix | 94 +++++++++++++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/ra/ratty/package.nix

diff --git a/pkgs/by-name/ra/ratty/package.nix b/pkgs/by-name/ra/ratty/package.nix
new file mode 100644
index 000000000000..922fc45f2dff
--- /dev/null
+++ b/pkgs/by-name/ra/ratty/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  versionCheckHook,
+  alsa-lib,
+  fontconfig,
+  udev,
+  vulkan-loader,
+  wayland,
+  libxkbcommon,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ratty";
+  version = "0.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "orhun";
+    repo = "ratty";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fDNlyTOhwI1nzNf2/Z9DWtTEdJCZEDogLu13ETbpJAw=";
+  };
+
+  cargoHash = "sha256-4oLBONIyC924UGTw0d9RzGvNBolWdLMzzC+mihcD3B0=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  # needed by bevy, see: https://github.com/bevyengine/bevy/blob/latest/docs/linux_dependencies.md
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    fontconfig
+    udev
+    vulkan-loader
+    wayland
+    libxkbcommon
+    libx11
+    libxcursor
+    libxi
+    libxrandr
+  ];
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_LDFLAGS = toString [
+      "-framework AppKit"
+      "-framework CoreAudio"
+      "-framework CoreFoundation"
+      "-framework CoreGraphics"
+      "-framework Foundation"
+      "-framework IOKit"
+      "-framework Metal"
+      "-framework QuartzCore"
+    ];
+  };
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf $out/bin/ratty \
+      --add-rpath ${
+        lib.makeLibraryPath [
+          alsa-lib
+          udev
+          vulkan-loader
+          libxkbcommon
+          libx11
+          libxcursor
+          libxi
+          libxrandr
+        ]
+      }
+  '';
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "GPU-rendered terminal emulator with inline 3D graphics";
+    homepage = "https://github.com/orhun/ratty";
+    changelog = "https://github.com/orhun/ratty/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ akosseres ];
+    mainProgram = "ratty";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
