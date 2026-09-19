From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nxc-rs: init at 0.4.8
Date: Sat, 19 Sep 2026 19:56:02 +0000
Message-ID: <565029.patch.47820da2d2d3@nixpkgs.nixlore.dev>
In-Reply-To: <565029@nixpkgs.nixlore.dev>
References: <565029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565029/commits/47820da2d2d3fdc19e8994de1f7473983a7ec8fa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Network Execution Toolkit

https://github.com/thrive-spectrexq/nxc-rs
---
 pkgs/by-name/nx/nxc-rs/package.nix | 67 ++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/nx/nxc-rs/package.nix

diff --git a/pkgs/by-name/nx/nxc-rs/package.nix b/pkgs/by-name/nx/nxc-rs/package.nix
new file mode 100644
index 000000000000..70d10b224e43
--- /dev/null
+++ b/pkgs/by-name/nx/nxc-rs/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  fetchFromGitHub,
+  krb5,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  sqlite,
+  versionCheckHook,
+  zlib,
+  zstd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nxc-rs";
+  version = "0.4.8";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "thrive-spectrexq";
+    repo = "nxc-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-h0OUv5CrGomXv9Yf4MkSFCOOl4YZ0Yy62mTkrqNUa8c=";
+  };
+
+  cargoHash = "sha256-HKQCs1feFE1stHf3fiNAu8eZLd1WcWw6GnnbrDv+al4=";
+
+  nativeBuildInputs = [
+    krb5
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    krb5
+    openssl
+    sqlite
+    zlib
+    zstd
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  env = {
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  checkFlagsArray = [
+    # Test requires raw socket/packet capture
+    "--skip=providers::tests::test_provider_debug_redacts_keys"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Network Execution Toolkit";
+    homepage = "https://github.com/thrive-spectrexq/nxc-rs";
+    changelog = "https://github.com/thrive-spectrexq/nxc-rs/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "nxc";
+  };
+})
