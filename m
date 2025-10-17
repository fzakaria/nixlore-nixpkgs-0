From: "rmgaray" <ramiro.sgaray@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hashcards: init at 0-unstable-2025-10-11
Date: Fri, 17 Oct 2025 23:36:29 +0000
Message-ID: <453073.patch.eff54c0ad5a4@nixpkgs.nixlore.dev>
In-Reply-To: <453073@nixpkgs.nixlore.dev>
References: <453073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453073/commits/eff54c0ad5a4d5a65d18f8e81a39ed06c7cd1c73
X-GitHub-Login: rmgaray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hashcards/package.nix | 37 +++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ha/hashcards/package.nix

diff --git a/pkgs/by-name/ha/hashcards/package.nix b/pkgs/by-name/ha/hashcards/package.nix
new file mode 100644
index 000000000000..172597e30153
--- /dev/null
+++ b/pkgs/by-name/ha/hashcards/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "hashcards";
+  version = "0-unstable-2025-10-11";
+
+  src = fetchFromGitHub {
+    owner = "eudoxia0";
+    repo = "hashcards";
+    rev = "ef6d4e70c7108a07edb88b34170d4ecb6d115dc7";
+    hash = "sha256-h3MQxcHdvkL3FQArvoYj+YACnyBNzFF//lZZl6dokUU=";
+  };
+
+  cargoHash = "sha256-2Rzc30QVDTsSEk3DLxqvPFN/Bu++1WVXFDMmvFCUAdU=";
+
+  nativeBuildInputs = [
+    openssl
+    pkg-config
+  ];
+
+  # For some reason, the pkg-config hook does not work for openssl
+  PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";
+
+  meta = {
+    description = "Text-based spaced repetition system";
+    mainProgram = "hashcards";
+    homepage = "https://github.com/eudoxia0/hashcards";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ rmgaray ];
+  };
+}
