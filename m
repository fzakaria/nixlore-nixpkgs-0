From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-glancer: init at 0.3.0
Date: Sat, 22 Aug 2026 15:59:45 +0000
Message-ID: <555434.patch.21b6282d98bd@nixpkgs.nixlore.dev>
In-Reply-To: <555434@nixpkgs.nixlore.dev>
References: <555434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555434/commits/21b6282d98bdef3af45316009a046934971a352e
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-glancer/package.nix | 58 ++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ru/rust-glancer/package.nix

diff --git a/pkgs/by-name/ru/rust-glancer/package.nix b/pkgs/by-name/ru/rust-glancer/package.nix
new file mode 100644
index 000000000000..5cb25a3614c8
--- /dev/null
+++ b/pkgs/by-name/ru/rust-glancer/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  libiconv,
+  rustfmt,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rust-glancer";
+  version = "0.3.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rust-glancer";
+    repo = "rust-glancer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3CdKyRsKbMfPBZ2UXgRmj+sKhQMl5GRuT7Pc2VkJpzs=";
+  };
+
+  cargoHash = "sha256-88gs9H8HgK8n/Qx2nncJQ/FQEiSmk+7HK8iCxzM+1bA=";
+
+  cargoBuildFlags = [
+    "--bin"
+    "rust-glancer"
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+  ];
+
+  # Upstream runs the workspace test suite through cargo-nextest (see Justfile).
+  useNextest = true;
+  doCheck = true;
+  nativeCheckInputs = [
+    rustfmt
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight Rust LSP that trades incompleteness for performance and low memory usage";
+    homepage = "https://rust-glancer.github.io/";
+    downloadPage = "https://github.com/rust-glancer/rust-glancer";
+    changelog = "https://github.com/rust-glancer/rust-glancer/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
+    maintainers = [ lib.maintainers.philocalyst ];
+    mainProgram = "rust-glancer";
+    platforms = lib.platforms.unix;
+  };
+})
