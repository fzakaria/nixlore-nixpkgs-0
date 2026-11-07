From: "Nitesh Balusu" <niteshbalusu@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rbitcoin: init at 0.9.0
Date: Sat, 07 Nov 2026 20:18:33 +0000
Message-ID: <584673.patch.2ed2441426a8@nixpkgs.nixlore.dev>
In-Reply-To: <584673@nixpkgs.nixlore.dev>
References: <584673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584673/commits/2ed2441426a8ca7f2b560106c8538325aedc3558
X-GitHub-Login: niteshbalusu11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bitcoin full node in Rust with pure-Rust consensus and a built-in
Electrum server. Ships rbitcoin-node and rbitcoin-cli.

Assisted-by: Claude Code (Claude Fable 5.1, claude-fable-5-1)
Co-Authored-By: Claude Fable 5.1 <noreply@anthropic.com>
---
 pkgs/by-name/rb/rbitcoin/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/rb/rbitcoin/package.nix

diff --git a/pkgs/by-name/rb/rbitcoin/package.nix b/pkgs/by-name/rb/rbitcoin/package.nix
new file mode 100644
index 000000000000..aacb17e1d04a
--- /dev/null
+++ b/pkgs/by-name/rb/rbitcoin/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rbitcoin";
+  version = "0.9.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rbitcoin-org";
+    repo = "rbitcoin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xLvGL1W6DQatGvYOQzHyHLSms1iuNFWiQRRr5byfpUQ=";
+  };
+
+  cargoHash = "sha256-MCt5EJ1MYOD3JrfMpqXxw60d7Q1Ny2IPX3ZctgEPqPk=";
+
+  # Only the node and the RPC client are products; the remaining workspace
+  # members are libraries, test harnesses and benchmarks.
+  cargoBuildFlags = [
+    "--package"
+    "rbitcoin-node"
+    "--package"
+    "rbitcoin-cli"
+  ];
+
+  # The consensus suite reads Bitcoin Core's test vectors from a git submodule
+  # it tries to fetch on demand, and the P2P suite depends on wall-clock
+  # timeouts. Neither works in the build sandbox.
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Bitcoin full node in Rust with pure-Rust consensus and a built-in Electrum server";
+    homepage = "https://github.com/rbitcoin-org/rbitcoin";
+    changelog = "https://github.com/rbitcoin-org/rbitcoin/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ niteshbalusu11 ];
+    mainProgram = "rbitcoin-node";
+  };
+})
