From: "Frederic Ruget" <fred@atlant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoback: init at 0.4.0
Date: Wed, 25 Nov 2026 12:36:32 +0000
Message-ID: <593035.patch.4c6a1e6fbf3a@nixpkgs.nixlore.dev>
In-Reply-To: <593035@nixpkgs.nixlore.dev>
References: <593035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593035/commits/4c6a1e6fbf3a6c6d921fb9274228be97a81a74f4
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Rust successor of reproto, from the same repository. Its plugin
tests run their plugins with python3, and it links the system jemalloc
(rust-jemalloc-sys).

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pr/protoback/package.nix | 87 +++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/pr/protoback/package.nix

diff --git a/pkgs/by-name/pr/protoback/package.nix b/pkgs/by-name/pr/protoback/package.nix
new file mode 100644
index 000000000000..3196fc87b3ff
--- /dev/null
+++ b/pkgs/by-name/pr/protoback/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  protobuf,
+  python3,
+  rust-jemalloc-sys,
+  versionCheckHook,
+
+  # passthru
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "protoback";
+  version = "0.4.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "douzebis";
+    repo = "prototools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zE8jDoPISjJg56cRjs0LJDDBQv9dWYAryg29RpZLsZU=";
+  };
+
+  cargoHash = "sha256-0r9goxXjNTPSdktSC7moIg39okYVFwEpoKwmSfQV23U=";
+
+  cargoBuildFlags = [
+    "-p"
+    "protoback"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "protoback"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # protoback's allocator: the system jemalloc, as the Rust hooks require.
+  buildInputs = [ rust-jemalloc-sys ];
+
+  # Some tests compile what protoback writes with protoc, and skip without it;
+  # the plugin tests run their plugins with python3.
+  nativeCheckInputs = [
+    protobuf
+    python3
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd protoback \
+      --bash <(PROTOBACK_COMPLETE=bash $out/bin/protoback) \
+      --zsh <(PROTOBACK_COMPLETE=zsh $out/bin/protoback) \
+      --fish <(PROTOBACK_COMPLETE=fish $out/bin/protoback)
+    PROTOBACK_GEN_MAN=$out/share/man/man1 $out/bin/protoback
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  # Only v-prefixed release tags
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
+  meta = {
+    description = "Give back the .proto sources a protobuf descriptor set was compiled from";
+    longDescription = ''
+      protoback reads protobuf descriptors (FileDescriptorSet files, or the
+      FileDescriptorProto records protoscan extracts from a binary) and
+      writes back the .proto sources they were compiled from: messages,
+      enums, services, options and comments where the descriptors keep
+      them. Its output can be made to compile with protoc, and it reports
+      what the descriptors don't let it rebuild exactly.
+    '';
+    homepage = "https://github.com/douzebis/prototools";
+    changelog = "https://github.com/douzebis/prototools/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ douzebis ];
+    mainProgram = "protoback";
+    platforms = lib.platforms.unix;
+  };
+})
