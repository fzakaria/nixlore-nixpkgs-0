From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] craft-anything: init at 0.6.1
Date: Sun, 01 Nov 2026 20:32:16 +0000
Message-ID: <581921.patch.c2fd36cae87f@nixpkgs.nixlore.dev>
In-Reply-To: <581921@nixpkgs.nixlore.dev>
References: <581921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581921/commits/c2fd36cae87f62be33decf95a5be17eb92deee4c
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/craft-anything/package.nix | 101 +++++++++++++++++++++
 1 file changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/cr/craft-anything/package.nix

diff --git a/pkgs/by-name/cr/craft-anything/package.nix b/pkgs/by-name/cr/craft-anything/package.nix
new file mode 100644
index 000000000000..71a407a542ce
--- /dev/null
+++ b/pkgs/by-name/cr/craft-anything/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  versionCheckHook,
+  fetchFromGitHub,
+  pkg-config,
+  vulkan-loader,
+  libxkbcommon,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxrandr,
+  wayland,
+  dbus,
+  craft-fonts,
+
+  nix-update-script,
+}:
+
+let
+  runtimeDeps = [
+    libxkbcommon
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    wayland
+    vulkan-loader
+    libxrandr
+    dbus
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "craft-anything";
+  version = "0.6.1";
+
+  __structuredAttrs = true;
+
+  env = {
+    CRAFT_FONTS_DIR = craft-fonts;
+    CRAFT_FONTS_REQUIRED = "1";
+  };
+
+  src = fetchFromGitHub {
+    owner = "storytold";
+    repo = "craft-anything";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dyVrrYM8X6HK5V3SfCGtAgkL3sSU2cPZqMA89WWkOm4=";
+  };
+
+  cargoHash = "sha256-jQV/FdM8TT2CyQ8OiK82Tmbmhg6YmToZ0XqKS7k7K1U=";
+
+  cargoBuildFlags = [
+    "--package=craft-anything"
+    "--package=craft-anything-cli"
+  ];
+
+  # The desktop app runs GPU-backed UI tests; keep CI to the CLI crate.
+  cargoTestFlags = [
+    "--package=craft-anything-cli"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 packaging/linux/ai.storyteller.craft-anything.desktop \
+      $out/share/applications/ai.storyteller.craft-anything.desktop
+    mkdir -p $out/share/icons
+    cp -R assets/app-icon/hicolor $out/share/icons/
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath ${lib.makeLibraryPath runtimeDeps} $out/bin/craft-anything
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Understand how software works and craft your own, reverse engineering workbench";
+    homepage = "https://github.com/storytold/craft-anything";
+    changelog = "https://github.com/storytold/craft-anything/releases/tag/${finalAttrs.src.tag}";
+    license =
+      with lib.licenses;
+      AND [
+        (OR [
+          mit
+          asl20
+        ])
+        ofl
+      ];
+    maintainers = with lib.maintainers; [ cleboost ];
+    mainProgram = "craft-anything";
+  };
+})
