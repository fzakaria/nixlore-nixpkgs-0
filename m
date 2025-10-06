From: "Brent Monning" <brent.monning.jr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chroma-visualizer: init at unstable-2025-10-06
Date: Mon, 06 Oct 2025 19:51:35 +0000
Message-ID: <449236.patch.d2d443b68d54@nixpkgs.nixlore.dev>
In-Reply-To: <449236@nixpkgs.nixlore.dev>
References: <449236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449236/commits/d2d443b68d54ebb22d16a841af0dfbcf0b8202d1
X-GitHub-Login: schrobingus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chroma-visualizer/package.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ch/chroma-visualizer/package.nix

diff --git a/pkgs/by-name/ch/chroma-visualizer/package.nix b/pkgs/by-name/ch/chroma-visualizer/package.nix
new file mode 100644
index 000000000000..8ef87d280ab5
--- /dev/null
+++ b/pkgs/by-name/ch/chroma-visualizer/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "chroma";
+  version = "unstable-2025-10-06";
+
+  src = fetchFromGitHub {
+    owner = "yuri-xyz";
+    repo = "chroma";
+    rev = "104a775eb091225802c408202a1daa88dc902d87";
+    hash = "sha256-8yYtZXOczGSmo8GgaoqWkGhKgzXeymPRkX8DBpN/y6c=";
+  };
+
+  cargoHash = "sha256-G0Ae2IlrdoJjpTdZ4615tWlSDatGf3LdMCwsTrZEnwg=";
+  cargoBuildFlags = [
+    "--features"
+    "audio"
+  ];
+
+  meta = {
+    homepage = "https://github.com/yuri-xyz/chroma";
+    description = "Shader-based audio visualizer for the terminal";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ schrobingus ];
+  };
+}
