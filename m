From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qobuz-player: init at 0.7.1
Date: Sun, 08 Feb 2026 00:39:46 +0000
Message-ID: <488148.patch.f50542642ea2@nixpkgs.nixlore.dev>
In-Reply-To: <488148@nixpkgs.nixlore.dev>
References: <488148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488148/commits/f50542642ea29b70d60c553402e1dc7792313324
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/qo/qobuz-player/package.nix | 45 ++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/qo/qobuz-player/package.nix

diff --git a/pkgs/by-name/qo/qobuz-player/package.nix b/pkgs/by-name/qo/qobuz-player/package.nix
new file mode 100644
index 000000000000..c193aaac2216
--- /dev/null
+++ b/pkgs/by-name/qo/qobuz-player/package.nix
@@ -0,0 +1,45 @@
+{
+  alsa-lib,
+  fetchFromGitHub,
+  lib,
+  openssl,
+  pkg-config,
+  protobuf,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "qobuz-player";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "SofusA";
+    repo = "qobuz-player";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LStCoBr3BblXRpuno+QKxyJstvrNmP+wub61491NkPY=";
+  };
+
+  cargoHash = "sha256-6fUwZkXurjV9yM2Mur0lAkgFxTAEmt92DFKzbPj3Vo4=";
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+
+  buildInputs = [
+    alsa-lib
+    openssl
+  ];
+
+  meta = {
+    description = "Tui, web and rfid player for Qobuz";
+    homepage = "https://github.com/SofusA/qobuz-player";
+    changelog = "https://github.com/SofusA/qobuz-player/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      felixsinger
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "qobuz-player";
+  };
+})
