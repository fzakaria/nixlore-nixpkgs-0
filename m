From: "Raffael Schneider" <raffael.schneider@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hx: init at 0.4.3
Date: Sun, 25 Jan 2026 15:48:28 +0000
Message-ID: <483671.patch.bdda0d952719@nixpkgs.nixlore.dev>
In-Reply-To: <483671@nixpkgs.nixlore.dev>
References: <483671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483671/commits/bdda0d9527191de42008e8284e11064cf298e3f7
X-GitHub-Login: raffaelschneider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fast, opinionated Haskell toolchain CLI written in Rust.
---
 pkgs/by-name/hx/hx/package.nix | 53 ++++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/hx/hx/package.nix

diff --git a/pkgs/by-name/hx/hx/package.nix b/pkgs/by-name/hx/hx/package.nix
new file mode 100644
index 000000000000..382a95507ea0
--- /dev/null
+++ b/pkgs/by-name/hx/hx/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+  pkg-config,
+  openssl,
+  libiconv,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hx";
+  version = "0.4.3";
+
+  src = fetchFromGitHub {
+    owner = "raskell-io";
+    repo = "hx";
+    rev = "v${version}";
+    hash = "sha256-ZxICrhqR7Vs/aomv77OoZTxx6AOYg+3Qj8lTmt0Hrqs=";
+  };
+
+  cargoHash = "sha256-32jxMXgcpdKiS1+03dTh3NnVCevBLp/Fq8ddRUBogpg=";
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd hx \
+      --bash <($out/bin/hx completions generate bash) \
+      --fish <($out/bin/hx completions generate fish) \
+      --zsh <($out/bin/hx completions generate zsh)
+  '';
+
+  meta = {
+    description = "Fast, opinionated Haskell toolchain CLI";
+    longDescription = ''
+      hx is a fast, batteries-included CLI for Haskell that wraps
+      ghc/cabal/ghcup into a unified, user-friendly interface. It provides
+      toolchain management, project initialization, building, testing,
+      formatting, and diagnostics in one tool.
+    '';
+    homepage = "https://hx.raskell.io";
+    changelog = "https://github.com/raskell-io/hx/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "hx";
+  };
+}
