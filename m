From: "Omar" <cerberusprogrammer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shiki: init at 0.8.2
Date: Mon, 27 Jul 2026 16:29:11 +0000
Message-ID: <546353.patch.15ef2749417c@nixpkgs.nixlore.dev>
In-Reply-To: <546353@nixpkgs.nixlore.dev>
References: <546353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546353/commits/15ef2749417c1f19b2f8c18616bbfbc23ebf214d
X-GitHub-Login: sazardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TUI note-taking app with a Yazi-style three-pane layout and modal
navigation, notes as plain Markdown + YAML frontmatter, each notebook its
own git repo.

cargoHash is used instead of cargoLock.lockFile: the latter reads the
lockfile out of `src` at evaluation time, which requires that
fetchFromGitHub derivation already realized (import-from-derivation).
nixpkgs' PR eval CI runs with allow-import-from-derivation=false and
fails identically on all three evaluated platforms with "source.drv is
not valid" for exactly this reason.

git2's Cargo.toml hardcodes the vendored-openssl feature (needed for the
project's own cross-platform release binaries, built outside nixpkgs);
OPENSSL_NO_VENDOR links nixpkgs' own openssl instead of compiling it from
source (same as nixpkgs' gitui package for the identical situation).
syntect's default features similarly pull in onig_sys; RUSTONIG_SYSTEM_LIBONIG
links nixpkgs' oniguruma instead of building its own copy (same as
nixpkgs' atac package).

https://github.com/sazardev/shiki

Assisted-by: Claude Code (Claude Sonnet 5)
---
 pkgs/by-name/sh/shiki/package.nix | 56 +++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/sh/shiki/package.nix

diff --git a/pkgs/by-name/sh/shiki/package.nix b/pkgs/by-name/sh/shiki/package.nix
new file mode 100644
index 000000000000..51926b4d5e5d
--- /dev/null
+++ b/pkgs/by-name/sh/shiki/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  perl,
+  nasm,
+  stdenv,
+  openssl,
+  oniguruma,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "shiki";
+  version = "0.8.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sazardev";
+    repo = "shiki";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-A78tDlq6FdWD3KhfWWlTJHhTg4dW0/FKDLQq6Kec1pU=";
+  };
+
+  cargoHash = "sha256-SRWB+DY/TWKk8NhG1aiARBooHuR5LD71brzvPkgNs14=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    perl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86_64 [ nasm ];
+
+  buildInputs = [
+    openssl
+    oniguruma
+  ];
+
+  env = {
+    # git2 hardcodes the vendored-openssl feature
+    OPENSSL_NO_VENDOR = 1;
+    # syntect's default features pull in onig_sys
+    RUSTONIG_SYSTEM_LIBONIG = true;
+  };
+
+  meta = {
+    description = "TUI note-taking app with a Yazi-style three-pane layout and modal navigation, notes as plain Markdown + YAML frontmatter, each notebook its own git repo";
+    homepage = "https://github.com/sazardev/shiki";
+    changelog = "https://github.com/sazardev/shiki/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sazardev ];
+    mainProgram = "shiki";
+  };
+})
