From: "Gerard Bosch" <gerard.bosch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tirith: init at 0.1.2
Date: Wed, 04 Feb 2026 23:59:17 +0000
Message-ID: <487079.patch.748686e27e85@nixpkgs.nixlore.dev>
In-Reply-To: <487079@nixpkgs.nixlore.dev>
References: <487079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487079/commits/748686e27e85d41abff3c2d90b431705fb390b89
X-GitHub-Login: gerardbosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tirith/package.nix | 47 ++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ti/tirith/package.nix

diff --git a/pkgs/by-name/ti/tirith/package.nix b/pkgs/by-name/ti/tirith/package.nix
new file mode 100644
index 000000000000..22b61184b001
--- /dev/null
+++ b/pkgs/by-name/ti/tirith/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  installShellFiles,
+  rustPlatform,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "tirith";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "sheeki03";
+    repo = "tirith";
+    rev = "v${version}";
+    hash = "sha256-WpaHsGDHBQaU8umNN8tWsDmraqo38wnOTCrcA18ss9A=";
+  };
+
+  cargoHash = "sha256-im/KpQyPlzqvKgItwMVbLscppArU0Z57r2pdOW3bn88=";
+
+  # Skip failing shell init tests in sandbox environment
+  checkFlags = [
+    "--skip=init_bash_output"
+    "--skip=init_zsh_output"
+  ];
+
+  nativeBuildInputs = lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd tirith \
+      --bash <("$out/bin/tirith" completions bash) \
+      --zsh <("$out/bin/tirith" completions zsh) \
+      --fish <("$out/bin/tirith" completions fish)
+  '';
+
+  meta = {
+    description = "Terminal security tool that guards against homograph attacks, pipe-to-shell exploits, and other command-line threats";
+    homepage = "https://github.com/sheeki03/tirith";
+    changelog = "https://github.com/sheeki03/tirith/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "tirith";
+  };
+}
