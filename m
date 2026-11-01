From: "Ricardo Correia" <someplaceguy@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hashsync: init at 1.0.0
Date: Sun, 01 Nov 2026 17:16:08 +0000
Message-ID: <581844.patch.aa5fd7a0a09d@nixpkgs.nixlore.dev>
In-Reply-To: <581844@nixpkgs.nixlore.dev>
References: <581844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581844/commits/aa5fd7a0a09d85f77a0fcfaf58623f02cfad03af
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hashsync runs a command on another host over SSH, like ssh, and
deduplicates the command's output or input against the files that the
receiving host already has: blocks of those files, found at any offset
of the stream, are sent as references instead of their contents. It
can be used as rsync's remote shell. The package also installs
hashsync-copy-closure, which copies Nix store closures like
nix-copy-closure, deduplicated against the destination's store.

https://github.com/someplaceguy/hashsync

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ha/hashsync/package.nix | 98 ++++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/ha/hashsync/package.nix

diff --git a/pkgs/by-name/ha/hashsync/package.nix b/pkgs/by-name/ha/hashsync/package.nix
new file mode 100644
index 000000000000..4e780bbb1d58
--- /dev/null
+++ b/pkgs/by-name/ha/hashsync/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
+  bashNonInteractive,
+  rsync,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hashsync";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "someplaceguy";
+    repo = "hashsync";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FLYlcVK3FvcO6Tz4HiHcCJd0Q+gQMOyBaUBdouovyRw=";
+  };
+
+  cargoHash = "sha256-jmC2xGcMvnuytf0XMxv4Vi83+NCMu0HGtzFSpdzjc7o=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+    # librocksdb-sys generates its bindings to RocksDB with bindgen.
+    rustPlatform.bindgenHook
+  ];
+
+  # patchShebangs points the `#!/usr/bin/env bash` of hashsync-copy-closure
+  # at this bash. With strictDeps, it only looks for interpreters in
+  # buildInputs.
+  buildInputs = [ bashNonInteractive ];
+
+  # Rust links static binaries as static PIEs, which fails with the static
+  # libstdc++ of nixpkgs, because that library isn't position independent.
+  # This variable adds to the flags that the Cargo configuration of nixpkgs
+  # gives the target, which RUSTFLAGS would replace.
+  env = lib.optionalAttrs stdenv.hostPlatform.isStatic {
+    "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_RUSTFLAGS" =
+      "-C relocation-model=static";
+  };
+
+  # The transfer tests run rsync with `hashsync ssh` as its remote shell.
+  nativeCheckInputs = [ rsync ];
+
+  checkFlags = [
+    # This test compares docs/hashsync.adoc, which isn't installed, with what
+    # pandoc makes of the man page, so its result depends on the version of
+    # pandoc.
+    "--skip=tests::the_asciidoc_page_matches_the_man_page"
+  ];
+
+  postInstall = ''
+    installManPage docs/hashsync.1
+
+    # hashsync-copy-closure runs the hashsync in the PATH. The wrapper puts the
+    # hashsync of this package first, but only on this host: with both --from
+    # and --to, the destination runs the functions of the script with its own
+    # PATH. The script stays out of bin so that its usage message shows its
+    # name, not the name of a wrapped file.
+    install -Dm755 extras/hashsync-copy-closure.sh \
+      $out/libexec/hashsync/hashsync-copy-closure
+    makeWrapper $out/libexec/hashsync/hashsync-copy-closure \
+      $out/bin/hashsync-copy-closure --prefix PATH : $out/bin
+
+    # The licenses of the bundled code require their notices to come with the
+    # binary, and the Apache License requires its text to come with
+    # hashsync-copy-closure.
+    install -Dm644 -t $out/share/doc/hashsync COPYING THIRD-PARTY-NOTICES \
+      extras/LICENSE-Apache-2.0
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Run a command over SSH, deduplicating its output or input against indexed files";
+    homepage = "https://github.com/someplaceguy/hashsync";
+    changelog = "https://github.com/someplaceguy/hashsync/releases/tag/${finalAttrs.src.tag}";
+    # hashsync-copy-closure is under the Apache License 2.0.
+    license = [
+      lib.licenses.gpl3Plus
+      lib.licenses.asl20
+    ];
+    maintainers = with lib.maintainers; [ someplaceguy ];
+    mainProgram = "hashsync";
+    platforms = lib.platforms.linux;
+  };
+})
