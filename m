From: "0xferrous" <0xferrous@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openwalletstandard: init at 1.3.2
Date: Wed, 13 May 2026 05:52:46 +0000
Message-ID: <519652.patch.60c15c7277fe@nixpkgs.nixlore.dev>
In-Reply-To: <519652@nixpkgs.nixlore.dev>
References: <519652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519652/commits/60c15c7277fec10f45e372a101f5cbd0e12c948d
X-GitHub-Login: 0xferrous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/op/openwalletstandard/package.nix | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/op/openwalletstandard/package.nix

diff --git a/pkgs/by-name/op/openwalletstandard/package.nix b/pkgs/by-name/op/openwalletstandard/package.nix
new file mode 100644
index 000000000000..74bfe32e5a9f
--- /dev/null
+++ b/pkgs/by-name/op/openwalletstandard/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "openwalletstandard";
+  version = "1.3.2";
+
+  src = fetchFromGitHub {
+    owner = "open-wallet-standard";
+    repo = "core";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ARAiGgo/yjTIKy/kj/tN9xHBRpxGk7jeIiMk76gFx/I=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/ows";
+  buildAndTestSubdir = "crates/ows-cli";
+  cargoHash = "sha256-b1Mo27e88l0J34PvFP5Ev0DSS76vxT/hnBbdY7Djb1M=";
+  # Upstream enables the `fast-kdf` dev-only feature in tests, which fails under release-profile checks.
+  checkType = "debug";
+
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "CLI for the Open Wallet Standard";
+    homepage = "https://openwallet.sh";
+    license = lib.licenses.mit;
+    mainProgram = "ows";
+    maintainers = with lib.maintainers; [ _0xferrous ];
+  };
+})
