From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2f: init at 0-unstable-2026-03-21
Date: Sun, 22 Mar 2026 22:56:06 +0000
Message-ID: <502334.patch.ce497a255fb0@nixpkgs.nixlore.dev>
In-Reply-To: <502334@nixpkgs.nixlore.dev>
References: <502334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502334/commits/ce497a255fb0187a77fd6ecd29c922bd347bf84f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2f/package.nix | 77 +++++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/v2/v2f/package.nix

diff --git a/pkgs/by-name/v2/v2f/package.nix b/pkgs/by-name/v2/v2f/package.nix
new file mode 100644
index 000000000000..24d2e98c394c
--- /dev/null
+++ b/pkgs/by-name/v2/v2f/package.nix
@@ -0,0 +1,77 @@
+{
+  autoPatchelfHook,
+  fetchFromGitHub,
+  lib,
+  libGL,
+  libgcc,
+  libx11,
+  libxcursor,
+  libxi,
+  libxkbcommon,
+  lua5_4_compat,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  stdenvNoCC,
+  wayland,
+}:
+
+let
+  lua = lua5_4_compat;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "v2f";
+  version = "0-unstable-2026-03-21";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ben-j-c";
+    repo = "verilog2factorio";
+    rev = "5a96763e2c170f5229c7f98615220fe682ef0894";
+    hash = "sha256-4J7GfIW9KYgXwEc9wUmyHo8s0sOUJfIBIGcBkH/E0gI=";
+  };
+
+  cargoHash = "sha256-O5htpvkUnWdRTbIusTHxCTFLu45z/ZsQdHNtF4OazpQ=";
+
+  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [ autoPatchelfHook ] ++ [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgcc
+    lua
+  ];
+
+  runtimeDependencies = lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    libGL
+    libx11
+    libxcursor
+    libxi
+    libxkbcommon
+    wayland
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Verilog to Factorio";
+    longDescription = ''
+      The purpose of this tool is to allow Factorio players to use
+      Verilog to describe combinator circuits.  An additional purpose
+      is to provide a simple API for describing combinators, so
+      players can manually create designs.
+
+      - Take a Verilog file and outputs json blueprint strings that
+        can be imported in Factorio 2.0.
+      - Exposes a Rust and Lua API for players to make designs in
+        code.
+    '';
+    homepage = "https://github.com/ben-j-c/verilog2factorio";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "v2f";
+  };
+})
