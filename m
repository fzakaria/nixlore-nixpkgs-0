From: =?utf-8?q?=E8=97=8D+85CD?= <50108258+kwaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auv: init at 0.0.38
Date: Mon, 12 Oct 2026 11:09:44 +0000
Message-ID: <573156.patch.5db488386ef6@nixpkgs.nixlore.dev>
In-Reply-To: <573156@nixpkgs.nixlore.dev>
References: <573156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573156/commits/5db488386ef6dc94454d4195aa26373ff251f58b
X-GitHub-Login: kwaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.1-Sol)
---
 pkgs/by-name/au/auv/package.nix | 97 +++++++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/au/auv/package.nix

diff --git a/pkgs/by-name/au/auv/package.nix b/pkgs/by-name/au/auv/package.nix
new file mode 100644
index 000000000000..44f1ac7105e1
--- /dev/null
+++ b/pkgs/by-name/au/auv/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  buildPackages,
+  cmake,
+  copyDesktopItems,
+  leptonica,
+  libxkbcommon,
+  makeDesktopItem,
+  nix-update-script,
+  openssl,
+  pipewire,
+  pkg-config,
+  tesseract,
+  versionCheckHook,
+  wayland,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "auv";
+  version = "0.0.38";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "moeru-ai";
+    repo = "auv";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y08dMwRzeSUXWFH05fJflZAhhxr0wMUdQz7a2PCA2Ug=";
+  };
+
+  cargoHash = "sha256-VHSpFj6T5qrRsVy5VtjCWuLaBMHMT7O4MYxvgAlyNq0=";
+
+  nativeBuildInputs = [
+    buildPackages.protobuf
+    cmake
+    copyDesktopItems
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    leptonica
+    libxkbcommon
+    openssl
+    pipewire
+    tesseract
+    wayland
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+    PROTOC = lib.getExe buildPackages.protobuf;
+  };
+
+  cargoBuildFlags = [ "-p=auv-cli" ];
+
+  # Device-local daemon tests require a root-owned, sticky /tmp, whose owner UID
+  # may be unmapped in Linux build sandboxes.
+  cargoTestFlags = finalAttrs.cargoBuildFlags ++ [
+    "--lib"
+    "--test=op_cli"
+  ];
+
+  checkFlags = [
+    # These unit tests also depend on the /tmp ownership check.
+    "--skip=commands::device_local::tests::replacing_control_directory_cannot_redirect_local_socket"
+    "--skip=commands::device_local::tests::socket_is_resolved_only_from_the_local_store"
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ai.moeru.auv";
+      desktopName = "AUV";
+      comment = finalAttrs.meta.description;
+      exec = finalAttrs.meta.mainProgram;
+      noDisplay = true;
+      terminal = false;
+    })
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OS automation toolkit, a programmable computer use";
+    homepage = "https://github.com/moeru-ai/auv";
+    changelog = "https://github.com/moeru-ai/auv/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "auv";
+    maintainers = with lib.maintainers; [ kwaa ];
+    platforms = lib.platforms.linux;
+  };
+})
