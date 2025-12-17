From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxfmt: init at 0.18.0
Date: Wed, 17 Dec 2025 12:59:54 +0000
Message-ID: <471658.patch.75b4343d3ea3@nixpkgs.nixlore.dev>
In-Reply-To: <471658@nixpkgs.nixlore.dev>
References: <471658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471658/commits/75b4343d3ea3f98cd8aa58bf16d186be993a4be6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxfmt/package.nix | 52 +++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ox/oxfmt/package.nix

diff --git a/pkgs/by-name/ox/oxfmt/package.nix b/pkgs/by-name/ox/oxfmt/package.nix
new file mode 100644
index 000000000000..b7198411ea99
--- /dev/null
+++ b/pkgs/by-name/ox/oxfmt/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+  rust-jemalloc-sys,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oxfmt";
+  version = "0.18.0";
+
+  src = fetchFromGitHub {
+    owner = "oxc-project";
+    repo = "oxc";
+    tag = "oxfmt_v${finalAttrs.version}";
+    hash = "sha256-AatmbW8UE8UbV533I2nhijHNlqIsgvtlE7X98uT7aTA=";
+  };
+
+  cargoHash = "sha256-4G52/8WZgNFM/vcHXBbtWabBZwWo3ZBVadFjOI2SmUk=";
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    rust-jemalloc-sys
+  ];
+
+  env.OXC_VERSION = finalAttrs.version;
+
+  cargoBuildFlags = [
+    "--bin=oxfmt"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Prettier-compatible code formatter";
+    homepage = "https://github.com/oxc-project/oxc";
+    changelog = "https://github.com/oxc-project/oxc/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.GaetanLepage ];
+    mainProgram = "oxfmt";
+  };
+})
