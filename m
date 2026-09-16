From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] hydra-evaluator: init at 0-unstable-2026-09-09
Date: Wed, 16 Sep 2026 07:14:50 +0000
Message-ID: <563797.patch.65c8b9c33fa5@nixpkgs.nixlore.dev>
In-Reply-To: <563797@nixpkgs.nixlore.dev>
References: <563797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563797/commits/65c8b9c33fa5396d804e53f7426170d6e42c5d7e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01WXgarR6c1r5vvR3FSAUGjP
---
 pkgs/by-name/hy/hydra-evaluator/package.nix | 51 +++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/hy/hydra-evaluator/package.nix

diff --git a/pkgs/by-name/hy/hydra-evaluator/package.nix b/pkgs/by-name/hy/hydra-evaluator/package.nix
new file mode 100644
index 000000000000..71d1d13e1c58
--- /dev/null
+++ b/pkgs/by-name/hy/hydra-evaluator/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  hydra,
+  pkg-config,
+  protobuf,
+  rust-jemalloc-sys,
+  nixosTests,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hydra-evaluator";
+  inherit (hydra) version src;
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-ULaL4B00O0ApZbBkv7GtLZWAoJI/ZNFPr+0FWsNp3OE=";
+
+  cargoBuildFlags = [
+    "--package"
+    "hydra-evaluator"
+  ];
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
+  passthru.tests = { inherit (nixosTests) hydra; };
+
+  meta = {
+    description = "Evaluator for the Nix-based continuous build system Hydra";
+    homepage = "https://github.com/NixOS/hydra";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "hydra-evaluator";
+    maintainers = with lib.maintainers; [
+      conni2461
+      das_j
+      helsinki-Jo
+      mindavi
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
