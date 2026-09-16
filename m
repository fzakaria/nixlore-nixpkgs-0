From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] hydra-builder: init at 0-unstable-2026-09-09
Date: Wed, 16 Sep 2026 07:14:49 +0000
Message-ID: <563797.patch.49e3ad32894f@nixpkgs.nixlore.dev>
In-Reply-To: <563797@nixpkgs.nixlore.dev>
References: <563797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563797/commits/49e3ad32894f6b0a299759b78f05f1169866b66d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01WXgarR6c1r5vvR3FSAUGjP
---
 pkgs/by-name/hy/hydra-builder/package.nix | 51 +++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/hy/hydra-builder/package.nix

diff --git a/pkgs/by-name/hy/hydra-builder/package.nix b/pkgs/by-name/hy/hydra-builder/package.nix
new file mode 100644
index 000000000000..5a49a63a6ad8
--- /dev/null
+++ b/pkgs/by-name/hy/hydra-builder/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  hydra,
+  pkg-config,
+  protobuf,
+  rust-jemalloc-sys,
+  withOtel ? false,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hydra-builder";
+  inherit (hydra) version src;
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-ULaL4B00O0ApZbBkv7GtLZWAoJI/ZNFPr+0FWsNp3OE=";
+
+  cargoBuildFlags = [
+    "--package"
+    "hydra-builder"
+  ];
+
+  buildFeatures = lib.optional withOtel "otel";
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+
+  buildInputs = [
+    protobuf
+    rust-jemalloc-sys
+  ];
+
+  # The unit tests spin up a PostgreSQL instance, which is not available in the
+  # sandbox.
+  doCheck = false;
+
+  meta = {
+    description = "Build agent for the Nix-based continuous build system Hydra";
+    homepage = "https://github.com/NixOS/hydra";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "hydra-builder";
+    maintainers = with lib.maintainers; [
+      conni2461
+      das_j
+      helsinki-Jo
+      mindavi
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
