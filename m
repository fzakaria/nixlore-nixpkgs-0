From: "Yus314" <91413196+Yus314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kasane: init at 0.6.0
Date: Sun, 29 Mar 2026 04:02:16 +0000
Message-ID: <504588.patch.c929ad77b83c@nixpkgs.nixlore.dev>
In-Reply-To: <504588@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588/commits/c929ad77b83c9659d9d5c29374373dfb31ecaef2
X-GitHub-Login: Yus314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kasane/package.nix | 105 +++++++++++++++++++++++++++++
 1 file changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/ka/kasane/package.nix

diff --git a/pkgs/by-name/ka/kasane/package.nix b/pkgs/by-name/ka/kasane/package.nix
new file mode 100644
index 000000000000..d69bf102a8e1
--- /dev/null
+++ b/pkgs/by-name/ka/kasane/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  kakoune,
+  makeBinaryWrapper,
+  versionCheckHook,
+  nix-update-script,
+  withGui ? true,
+  vulkan-loader,
+  wayland,
+  libxkbcommon,
+  libx11,
+  libxcursor,
+  libxrandr,
+  libxi,
+  fontconfig,
+  freetype,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "kasane";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "Yus314";
+    repo = "kasane";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1RyZfIRLviW3PTfQn7uTpt6OEtgrbZu6LFFIUVC+Wwc=";
+  };
+
+  cargoHash = "sha256-WQEpg5+AxpgsldKcYkfMEx0SSXHfnU6H1pXXiXPLQN8=";
+
+  cargoBuildFlags = [
+    "-p"
+    "kasane"
+  ];
+  buildFeatures = lib.optional withGui "gui";
+
+  # gui feature only exists in the kasane crate, not in test targets
+  checkFeatures = [ ];
+
+  # kasane crate tests require a running kakoune process
+  cargoTestFlags = [
+    "-p"
+    "kasane-core"
+    "-p"
+    "kasane-tui"
+  ];
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals (withGui && stdenv.hostPlatform.isLinux) [
+    fontconfig
+    freetype
+    libx11
+    libxcursor
+    libxi
+    libxkbcommon
+    libxrandr
+    vulkan-loader
+    wayland
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/kasane \
+      --prefix PATH : ${lib.makeBinPath [ kakoune ]}
+  '';
+
+  # Vulkan, Wayland, and libxkbcommon are loaded via dlopen at runtime.
+  # Add their paths after shrink-rpath so they are preserved.
+  postFixup = lib.optionalString (withGui && stdenv.hostPlatform.isLinux) ''
+    patchelf --add-rpath ${
+      lib.makeLibraryPath [
+        vulkan-loader
+        wayland
+        libxkbcommon
+      ]
+    } $out/bin/.kasane-wrapped
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Alternative frontend for the Kakoune text editor";
+    homepage = "https://github.com/Yus314/kasane";
+    license = with lib.licenses; [
+      mit # OR
+      asl20
+    ];
+    changelog = "https://github.com/Yus314/kasane/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ yus314 ];
+    mainProgram = "kasane";
+  };
+})
