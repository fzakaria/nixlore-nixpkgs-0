From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayscriber: init at 0.7.2
Date: Sat, 22 Nov 2025 11:46:36 +0000
Message-ID: <463974.patch.3cbdb6c26806@nixpkgs.nixlore.dev>
In-Reply-To: <463974@nixpkgs.nixlore.dev>
References: <463974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463974/commits/3cbdb6c26806e94c0b1b5ddcd38a25a2f26e1cb5
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/wa/wayscriber/package.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/wa/wayscriber/package.nix

diff --git a/pkgs/by-name/wa/wayscriber/package.nix b/pkgs/by-name/wa/wayscriber/package.nix
new file mode 100644
index 000000000000..0277f9089b20
--- /dev/null
+++ b/pkgs/by-name/wa/wayscriber/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  pango,
+  libxkbcommon,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  name = "wayscriber";
+  version = "0.7.2";
+
+  src = fetchFromGitHub {
+    owner = "devmobasa";
+    repo = "wayscriber";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2CBSonwYa0lxhDYp1To08VicoNrAQkKwhJxZd0Iu+P0=";
+  };
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    pango
+    libxkbcommon
+  ];
+  cargoHash = "sha256-DjC8UOGSMqinr5p+Jzot7sRV1AP9xn4AwWXKRDZLdU4=";
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "ZoomIt-like screen annotation tool for Wayland compositors, written in Rust";
+    homepage = "https://wayscriber.com";
+    changelog = "https://github.com/devmobasa/wayscriber/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      leiserfg
+    ];
+    mainProgram = "wayscriber";
+    platforms = lib.platforms.linux;
+  };
+})
