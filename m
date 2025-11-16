From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lobtui: init at 0.3.1
Date: Sun, 16 Nov 2025 20:28:36 +0000
Message-ID: <462364.patch.42bbbc2e5836@nixpkgs.nixlore.dev>
In-Reply-To: <462364@nixpkgs.nixlore.dev>
References: <462364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462364/commits/42bbbc2e5836895cbc3a7f940d0e9c69c0ba3617
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/lo/lobtui/package.nix | 40 ++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/lo/lobtui/package.nix

diff --git a/pkgs/by-name/lo/lobtui/package.nix b/pkgs/by-name/lo/lobtui/package.nix
new file mode 100644
index 000000000000..67c8d974d7ca
--- /dev/null
+++ b/pkgs/by-name/lo/lobtui/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lobtui";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "pythops";
+    repo = "lobtui";
+    rev = "v${version}";
+    hash = "sha256-Ig/KdCuQZYSiCydouN29IsIRKh8qngtzcOknTozDRRM=";
+  };
+
+  cargoHash = "sha256-Cj6hf/dizIv2pKbQvyRqqIz5k3AW3cdfpCaIHvk8G9o=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  meta = {
+    description = "TUI for lobste.rs website";
+    homepage = "https://github.com/pythops/lobtui";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+    ];
+    mainProgram = "lobtui";
+    platforms = lib.platforms.linux;
+  };
+}
