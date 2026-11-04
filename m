From: "dtvillafana" <82293276+dtvillafana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hokum: init at 0.1.3
Date: Wed, 04 Nov 2026 21:39:34 +0000
Message-ID: <583331.patch.e9240018b54c@nixpkgs.nixlore.dev>
In-Reply-To: <583331@nixpkgs.nixlore.dev>
References: <583331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583331/commits/e9240018b54cf47d072fd38a6dfcdd4a52b678ca
X-GitHub-Login: dtvillafana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the stable Wayland notification daemon from source, with desktop,
D-Bus and systemd user-session integration. Track stable releases with
nix-update-script.

Patch activation files before compilation, use an absolute systemctl path,
and derive the changelog URL from the source tag.

Assisted-by: OpenCode (GPT-6.1 Sol)
---
 pkgs/by-name/ho/hokum/package.nix | 93 +++++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/ho/hokum/package.nix

diff --git a/pkgs/by-name/ho/hokum/package.nix b/pkgs/by-name/ho/hokum/package.nix
new file mode 100644
index 000000000000..b1b3132f98cd
--- /dev/null
+++ b/pkgs/by-name/ho/hokum/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  copyDesktopItems,
+  pkg-config,
+  makeBinaryWrapper,
+  runtimeShell,
+  libxkbcommon,
+  wayland,
+  vulkan-loader,
+  systemd,
+  xdg-utils,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hokum";
+  version = "0.1.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "anomalyco";
+    repo = "hokum";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+CS6Rq3lQsli+F7GR56vejJfkHFWRI+dJV7AnWkMs60=";
+  };
+
+  cargoHash = "sha256-r3vn64VQ0CezL+j8VUckrdNkhPxPs4Z9Q/J0jOtqNLo=";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    pkg-config
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    (lib.getLib stdenv.cc.cc)
+    libxkbcommon
+    wayland
+  ];
+
+  # Rune loads these libraries with dlopen rather than linking against them.
+  runtimeDependencies = [
+    wayland
+    vulkan-loader
+  ];
+
+  desktopItems = [ "packaging/hokum.desktop" ];
+
+  postPatch = ''
+    # Use store paths for D-Bus and systemd activation, including the shell condition.
+    substituteInPlace packaging/hokum.service \
+      --replace-fail /bin/sh ${runtimeShell} \
+      --replace-fail /usr/bin/hokum $out/bin/hokum
+    substituteInPlace packaging/app.hokum.Notifications.service \
+      --replace-fail /usr/bin/hokum $out/bin/hokum
+
+    substituteInPlace src/main.rs src/update.rs \
+      --replace-fail 'Command::new("systemctl")' 'Command::new("${lib.getExe' systemd "systemctl"}")'
+  '';
+
+  postInstall = ''
+    install -Dm644 packaging/hokum.service $out/lib/systemd/user/hokum.service
+    install -Dm644 packaging/app.hokum.Notifications.service \
+      $out/share/dbus-1/services/app.hokum.Notifications.service
+
+    wrapProgram $out/bin/hokum \
+      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
+  '';
+
+  passthru.updateScript = nix-update-script {
+    # Track stable releases, not the development channel.
+    extraArgs = [
+      "--version-regex"
+      "v([0-9]+[.][0-9]+[.][0-9]+)"
+    ];
+  };
+
+  meta = {
+    description = "Freedesktop notification daemon for Wayland, drawn with Rune";
+    homepage = "https://hokum.app";
+    changelog = "https://github.com/anomalyco/hokum/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dtvillafana ];
+    mainProgram = "hokum";
+    platforms = lib.platforms.linux;
+  };
+})
