From: "Kris Taileer" <191796700+Kris-Taileer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] unpaxer: init at 0.3.1
Date: Thu, 03 Dec 2026 22:18:11 +0000
Message-ID: <597232.patch.6bf97fb1a503@nixpkgs.nixlore.dev>
In-Reply-To: <597232@nixpkgs.nixlore.dev>
References: <597232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597232/commits/6bf97fb1a5032136a73ec124f676637a03fab1e6
X-GitHub-Login: Kris-Taileer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/un/unpaxer/package.nix | 55 +++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/un/unpaxer/package.nix

diff --git a/pkgs/by-name/un/unpaxer/package.nix b/pkgs/by-name/un/unpaxer/package.nix
new file mode 100644
index 000000000000..11982412edef
--- /dev/null
+++ b/pkgs/by-name/un/unpaxer/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  libarchive,
+  libjpeg_turbo,
+  xz,
+  zstd,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "unpaxer";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "Kris-Taileer";
+    repo = "UNpaXer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-awebF0GL3CpJBbMI9Ej5kj+VX+PWeeBpaHhn+hZmEMM=";
+  };
+
+  cargoHash = "sha256-yxk85vHhRI/g+X/cLFQNlK//P5uzKRXoHT8Yj8eMltU=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    libarchive
+    libjpeg_turbo
+    xz
+    zstd
+  ];
+
+  buildFeatures = [ "zstd/pkg-config" ];
+
+  postInstall = ''
+    install -Dm644 -t "$out/share/doc/unpaxer" LICENSE NOTICE
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Recursive extractor for archives and embedded files";
+    homepage = "https://github.com/Kris-Taileer/UNpaXer";
+    changelog = "${finalAttrs.meta.homepage}/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.Kris-Taileer ];
+    mainProgram = "unpaxer";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
+  };
+})
