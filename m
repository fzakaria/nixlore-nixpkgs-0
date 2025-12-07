From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] floresta: init at 0.9.0
Date: Sun, 07 Dec 2025 23:31:30 +0000
Message-ID: <468827.patch.b8ab0e464722@nixpkgs.nixlore.dev>
In-Reply-To: <468827@nixpkgs.nixlore.dev>
References: <468827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468827/commits/b8ab0e4647220aed4d9cb7016cdcd79b94e781cd
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/floresta/package.nix | 65 ++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/fl/floresta/package.nix

diff --git a/pkgs/by-name/fl/floresta/package.nix b/pkgs/by-name/fl/floresta/package.nix
new file mode 100644
index 000000000000..466139523915
--- /dev/null
+++ b/pkgs/by-name/fl/floresta/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  pkg-config,
+  boost,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "floresta";
+  version = "0.9.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "getfloresta";
+    repo = "Floresta";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-8GXCHvk6xxT93c073W15L0+xpri8lQvIcIdDcPead8I=";
+  };
+
+  cargoHash = "sha256-6xsCBw1rO36crFsAaJz42zHpbWju3umr1ppbflJ4uG8=";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    boost
+    openssl
+  ];
+
+  cargoBuildFlags = [
+    "--package"
+    "florestad"
+    "--package"
+    "floresta-cli"
+  ];
+  cargoInstallFlags = finalAttrs.cargoBuildFlags;
+
+  # Tests rely on external services (bitcoind).
+  doCheck = false;
+
+  strictDeps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fully-validating Utreexo-based lightweight Bitcoin node with Electrum server";
+    homepage = "https://github.com/getfloresta/Floresta";
+    changelog = "https://github.com/getfloresta/Floresta/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "florestad";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ starius ];
+  };
+})
