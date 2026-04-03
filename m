From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btest: init at 0.6.2
Date: Fri, 03 Apr 2026 11:19:52 +0000
Message-ID: <506275.patch.e5f578b68459@nixpkgs.nixlore.dev>
In-Reply-To: <506275@nixpkgs.nixlore.dev>
References: <506275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506275/commits/e5f578b6845948da5ec9a65b1015a1234046e95d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bandwidth Test server and client

https://github.com/manawenuz/btest-rs
---
 pkgs/by-name/bt/btest/package.nix | 52 +++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/bt/btest/package.nix

diff --git a/pkgs/by-name/bt/btest/package.nix b/pkgs/by-name/bt/btest/package.nix
new file mode 100644
index 000000000000..451e8f9c0394
--- /dev/null
+++ b/pkgs/by-name/bt/btest/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  sqlite,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "btest";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "manawenuz";
+    repo = "btest-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ltePF8HX46FDbdyq30u19FNVpIwPxhOo8AgNvKRzKHE=";
+  };
+
+  cargoHash = "sha256-8AO7eTzZMzvNWcls3VXP0kPun/D5gsA1ih0FOqZ57R0=";
+
+  postPatch = ''
+    # https://github.com/manawenuz/btest-rs/pull/1
+    substituteInPlace Cargo.toml \
+      --replace-fail "0.6.0" "${finalAttrs.version}"
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  buildInputs = [
+    openssl
+    sqlite
+  ];
+
+  # Tests require network features
+  doCheck = false;
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "Bandwidth Test server and client";
+    homepage = "https://github.com/manawenuz/btest-rs";
+    changelog = "https://github.com/manawenuz/btest-rs/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "btest";
+  };
+})
