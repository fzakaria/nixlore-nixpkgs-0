From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rbitcoin: init at 0.9.2
Date: Fri, 06 Nov 2026 22:09:18 +0000
Message-ID: <584178.patch.1648bf779568@nixpkgs.nixlore.dev>
In-Reply-To: <584178@nixpkgs.nixlore.dev>
References: <584178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584178/commits/1648bf7795689ace33489652394f3a7be33afe74
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbitcoin/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/rb/rbitcoin/package.nix

diff --git a/pkgs/by-name/rb/rbitcoin/package.nix b/pkgs/by-name/rb/rbitcoin/package.nix
new file mode 100644
index 000000000000..b4dccc25772e
--- /dev/null
+++ b/pkgs/by-name/rb/rbitcoin/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "rbitcoin";
+  version = "0.9.2";
+
+  src = fetchFromGitHub {
+    owner = "rbitcoin-org";
+    repo = "rbitcoin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3pYDoPeu/ymprsZ7qm0bPJ3dN4YgmfxMpY77BFNVeRg=";
+  };
+
+  cargoHash = "sha256-0b2CnMuJ2iNgjPBhh3h74X4zn0rn+nWmuCnVpf43710=";
+
+  cargoBuildFlags = [
+    "-p"
+    "rbitcoin-node"
+    "-p"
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
+    description = "Bitcoin full node and command-line client written in Rust";
+    homepage = "https://github.com/rbitcoin-org/rbitcoin";
+    changelog = "https://github.com/rbitcoin-org/rbitcoin/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [
+      niteshbalusu11
+      prusnak
+    ];
+    mainProgram = "rbitcoin-node";
+  };
+})
