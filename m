From: "Shiven Garia" <shivengaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpg-tui: init at 0.11.1
Date: Sat, 07 Mar 2026 11:11:50 +0000
Message-ID: <497520.patch.f55eb7b9fdb1@nixpkgs.nixlore.dev>
In-Reply-To: <497520@nixpkgs.nixlore.dev>
References: <497520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497520/commits/f55eb7b9fdb1173bcbc3a62f9f9206f0250b2646
X-GitHub-Login: Shiven0504
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terminal User Interface for GnuPG key management.
https://github.com/orhun/gpg-tui
---
 pkgs/by-name/gp/gpg-tui/package.nix | 73 +++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/gp/gpg-tui/package.nix

diff --git a/pkgs/by-name/gp/gpg-tui/package.nix b/pkgs/by-name/gp/gpg-tui/package.nix
new file mode 100644
index 000000000000..b08b0dcd3021
--- /dev/null
+++ b/pkgs/by-name/gp/gpg-tui/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  gpgme,
+  libgpg-error,
+  libxcb,
+  libxkbcommon,
+  stdenv,
+  darwin,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gpg-tui";
+  version = "0.11.1";
+
+  src = fetchFromGitHub {
+    owner = "orhun";
+    repo = "gpg-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qGm0eHpVFGn8tNdEnmQ4oIfjCxyixMFYdxih7pHvGH0=";
+  };
+
+  cargoHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      gpgme
+      libgpg-error
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libxcb
+      libxkbcommon
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.AppKit
+    ];
+
+  # tests require gpg-agent with a running keyring
+  doCheck = false;
+
+  postInstall = ''
+    installManPage man/gpg-tui.1 man/gpg-tui.toml.5
+
+    mkdir -p completions
+    OUT_DIR=completions $out/bin/gpg-tui-completions
+    installShellCompletion \
+      completions/gpg-tui.{bash,fish} \
+      --zsh completions/_gpg-tui
+
+    rm -f $out/bin/gpg-tui-completions
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Manage your GnuPG keys with ease!";
+    homepage = "https://github.com/orhun/gpg-tui";
+    changelog = "https://github.com/orhun/gpg-tui/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "gpg-tui";
+    platforms = lib.platforms.unix;
+  };
+})
