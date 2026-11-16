From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxiduct: init at 1.0.7
Date: Mon, 16 Nov 2026 21:23:34 +0000
Message-ID: <589179.patch.6bd3b760b359@nixpkgs.nixlore.dev>
In-Reply-To: <589179@nixpkgs.nixlore.dev>
References: <589179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589179/commits/6bd3b760b3598925db24130fa03a85795db317a5
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TCP/UDP proxy that detects and closes dead connections.

https://github.com/6543/oxiduct
---
 pkgs/by-name/ox/oxiduct/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ox/oxiduct/package.nix

diff --git a/pkgs/by-name/ox/oxiduct/package.nix b/pkgs/by-name/ox/oxiduct/package.nix
new file mode 100644
index 000000000000..13094f4b2f76
--- /dev/null
+++ b/pkgs/by-name/ox/oxiduct/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oxiduct";
+  version = "1.0.7";
+
+  src = fetchFromGitHub {
+    owner = "6543";
+    repo = "oxiduct";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MeougKVPI/H244V1h1Q//8ceCbqY48qOZ6PhH3/sNfk=";
+  };
+
+  cargoHash = "sha256-B4f9ITgaiIfkCOc1637hjFVFzvPqHiVsJHbqfpf5r08=";
+
+  # buildRustPackage exports an empty RUST_LOG, which oxiduct rejects
+  preCheck = ''
+    unset RUST_LOG
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "TCP/UDP proxy with dead-connection detection";
+    homepage = "https://github.com/6543/oxiduct";
+    changelog = "https://github.com/6543/oxiduct/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = lib.maintainers._6543;
+    mainProgram = "oxiduct";
+  };
+})
