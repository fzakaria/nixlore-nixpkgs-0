From: "Nicola Brisotto" <nicolabrisotto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openproject-cli: init at 0.5.3
Date: Sun, 21 Sep 2025 17:10:04 +0000
Message-ID: <445012.patch.5f8841efe198@nixpkgs.nixlore.dev>
In-Reply-To: <445012@nixpkgs.nixlore.dev>
References: <445012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445012/commits/5f8841efe198aeda6a7b3b4ef79bfbeb3a261700
X-GitHub-Login: breezeight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenProject CLI is a command line tool for interacting with the
OpenProject API v3. It provides commands for managing projects,
work packages, and notifications directly from the terminal.

Features:
- Supports Linux and macOS
- Generates shell completions for bash, zsh, and fish
- Provides both 'openproject-cli' and 'op' command aliases

Tested on:
- macOS aarch64-darwin
- Linux x86_64
---
 pkgs/by-name/op/openproject-cli/package.nix | 64 +++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/op/openproject-cli/package.nix

diff --git a/pkgs/by-name/op/openproject-cli/package.nix b/pkgs/by-name/op/openproject-cli/package.nix
new file mode 100644
index 000000000000..1978b84b6f3a
--- /dev/null
+++ b/pkgs/by-name/op/openproject-cli/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  go_1_25,
+}:
+
+buildGoModule rec {
+  pname = "openproject-cli";
+  version = "0.5.3";
+
+  src = fetchFromGitHub {
+    owner = "opf";
+    repo = "openproject-cli";
+    rev = version;
+    hash = "sha256-5dovK9A2l+bT6hLGw8gyciK1p0ucGmdEX3qdC9zvJR4=";
+  };
+
+  vendorHash = "sha256-HiS8yHb8o2xdsCDKmebhJOCZpG/3rmE3zKcoaMYTxTE=";
+
+  # specify Go version explicitly
+  go = go_1_25;
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    # Create the canonical alias
+    ln -s "$out/bin/openproject-cli" "$out/bin/op"
+
+    # Set a writable HOME to avoid /homeless-shelter errors
+    export HOME="$PWD/tmp-home"
+    mkdir -p "$HOME"
+
+    # Generate completions into a temporary directory
+    mkdir -p completions
+    PATH="$out/bin:$PATH"
+
+    op completion bash > completions/op
+    op completion zsh > completions/op.zsh
+    op completion fish > completions/op.fish
+
+    # Install to correct standard locations
+    installShellCompletion \
+      --bash completions/op \
+      --zsh completions/op.zsh \
+      --fish completions/op.fish
+  '';
+
+  meta = with lib; {
+    description = "CLI for OpenProject API v3";
+    homepage = "https://github.com/opf/openproject-cli";
+    license = licenses.gpl3Only; # check LICENSE file to confirm
+    platforms = platforms.unix;
+    mainProgram = "openproject-cli";
+  };
+}
