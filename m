From: "Antonio" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitre-attack-navigator: init at 0-unstable-2025-08-25
Date: Tue, 26 Aug 2025 08:26:36 +0000
Message-ID: <437050.patch.2b7cb86d91c4@nixpkgs.nixlore.dev>
In-Reply-To: <437050@nixpkgs.nixlore.dev>
References: <437050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437050/commits/2b7cb86d91c481670d9d4ddd77b9adbb75d66c50
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mi/mitre-attack-navigator/package.nix     | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/mi/mitre-attack-navigator/package.nix

diff --git a/pkgs/by-name/mi/mitre-attack-navigator/package.nix b/pkgs/by-name/mi/mitre-attack-navigator/package.nix
new file mode 100644
index 000000000000..f8a600b8a2c8
--- /dev/null
+++ b/pkgs/by-name/mi/mitre-attack-navigator/package.nix
@@ -0,0 +1,65 @@
+{
+  rustPlatform,
+  lib,
+  fetchFromGitHub,
+  npmHooks,
+  fetchNpmDeps,
+  wrapGAppsHook3,
+  cargo-tauri,
+  nodejs,
+  pkg-config,
+  gtk3,
+  openssl,
+  webkitgtk_4_1,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mitre-attack-navigator";
+  version = "0-unstable-2025-08-25";
+
+  src = fetchFromGitHub {
+    owner = "Athena-OS";
+    repo = "mitre-attack-navigator";
+    rev = "efb4c43ef4ce61d9a854974064ce137bbeef224e";
+    hash = "sha256-ZsERmodvTqA0Eh1rH+rPBRpYzb/T1ujpfPWys66PbRo=";
+    fetchSubmodules = true;
+  };
+
+  npmDeps = fetchNpmDeps {
+    inherit src;
+    hash = "sha256-k0xjXPQsgalIXtuNCFxMWL/qCvhSRp7i6db00Gwlq1Y=";
+  };
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = "src-tauri";
+
+  cargoHash = "sha256-/UnM7xyH5SUDLSPE1m3R0MAl47yWOa37YiSlL3AwZAg=";
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    wrapGAppsHook3
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk3
+    openssl
+    webkitgtk_4_1
+  ];
+
+  postInstall = ''
+    rm -f $out/share/applications/*.desktop
+    install -Dm644 attack-navigator.desktop -t $out/share/applications
+  '';
+
+  meta = {
+    homepage = "https://github.com/Athena-OS/mitre-attack-navigator";
+    description = "A Tauri-based desktop app for MITRE's ATT&CK Navigator cybersecurity framework";
+    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    mainProgram = "attack-navigator";
+    license = lib.licenses.gpl3Plus;
+  };
+}
