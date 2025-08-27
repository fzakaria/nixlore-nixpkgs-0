From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtk-uartboot: init at 0-unstable-2024-12-07
Date: Wed, 27 Aug 2025 20:05:58 +0000
Message-ID: <437650.patch.c0750cee3d32@nixpkgs.nixlore.dev>
In-Reply-To: <437650@nixpkgs.nixlore.dev>
References: <437650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437650/commits/c0750cee3d328bf0bc6da910a9a58045e1252f5f
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtk-uartboot/package.nix | 28 ++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/mt/mtk-uartboot/package.nix

diff --git a/pkgs/by-name/mt/mtk-uartboot/package.nix b/pkgs/by-name/mt/mtk-uartboot/package.nix
new file mode 100644
index 000000000000..54f7ea49330b
--- /dev/null
+++ b/pkgs/by-name/mt/mtk-uartboot/package.nix
@@ -0,0 +1,28 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mtk-uartboot";
+  version = "0-unstable-2024-12-07";
+
+  src = fetchFromGitHub {
+    owner = "981213";
+    repo = "mtk_uartboot";
+    rev = "b0ec7bdf1bab7089df948e745e17d206f3426dc1";
+    hash = "sha256-wUF1e0TfP9khfC9WruJkIg4j4DClOJTTPRABIe4Ma4U=";
+  };
+
+  cargoHash = "sha256-DtYCSPcyLDYeo9fIQpHGdm5r6ijRAzsDExWcDuSvh/o=";
+
+  meta = {
+    description = "Tool to load and execute binaries over UART for Mediatek SoCs";
+    homepage = "https://github.com/981213/mtk_uartboot";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "mtk_uartboot";
+    maintainers = [ lib.maintainers.jmbaur ];
+    platforms = lib.platforms.unix;
+  };
+})
