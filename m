From: "jjy" <jjyruby@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ckb: init at 0.202.0
Date: Mon, 04 Aug 2025 06:58:15 +0000
Message-ID: <430842.patch.ecbf80d159ec@nixpkgs.nixlore.dev>
In-Reply-To: <430842@nixpkgs.nixlore.dev>
References: <430842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430842/commits/ecbf80d159ec748f11be4e793dd1c34a8730c345
X-GitHub-Login: jjyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ck/ckb/package.nix | 56 +++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ck/ckb/package.nix

diff --git a/pkgs/by-name/ck/ckb/package.nix b/pkgs/by-name/ck/ckb/package.nix
new file mode 100644
index 000000000000..55511478c88c
--- /dev/null
+++ b/pkgs/by-name/ck/ckb/package.nix
@@ -0,0 +1,56 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  ckb,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+  testers,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ckb";
+  version = "0.202.0";
+
+  src = fetchFromGitHub {
+    owner = "nervosnetwork";
+    repo = "ckb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LE+w5RHkDk+1Zu2RZgPyHbHJ92C1oAxGEcVc3Qo2lQc=";
+  };
+
+  cargoHash = "sha256-R7XV//e6n6afbad7HgwlcNwQRdO0xFZ0UGy1SU294Fs=";
+
+  buildFeatures = lib.optionals (stdenv.hostPlatform.isDarwin) [ "portable" ];
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  env.OPENSSL_NO_VENDOR = true;
+  __darwinAllowLocalNetworking = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "The Nervos CKB is a public permissionless blockchain, and the layer 1 of Nervos network.";
+    homepage = "https://www.nervos.org/";
+    downloadPage = "https://github.com/nervosnetwork/ckb";
+    changelog = "https://github.com/nervosnetwork/ckb/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      jjy
+    ];
+    mainProgram = "ckb";
+  };
+})
