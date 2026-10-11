From: "Frederic Ruget" <fred@atlant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoscan: init at 0.3.2
Date: Sun, 11 Oct 2026 17:53:53 +0000
Message-ID: <572904.patch.60b889c833ca@nixpkgs.nixlore.dev>
In-Reply-To: <572904@nixpkgs.nixlore.dev>
References: <572904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572904/commits/60b889c833caa96396521e1641fecd925abecbfb
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pr/protoscan/package.nix | 73 +++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/pr/protoscan/package.nix

diff --git a/pkgs/by-name/pr/protoscan/package.nix b/pkgs/by-name/pr/protoscan/package.nix
new file mode 100644
index 000000000000..5a3fd3a7ccfb
--- /dev/null
+++ b/pkgs/by-name/pr/protoscan/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+
+  # passthru
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "protoscan";
+  version = "0.3.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "douzebis";
+    repo = "prototools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wNeO5GUz0XkUpdiIGp4xWXf7Ol2pmfnqspCbeTAKmKs=";
+  };
+
+  cargoHash = "sha256-4F/ZRjvaFPTJALcRZ0j8bMwIRAaTTghf4fCbx2+6z3M=";
+
+  cargoBuildFlags = [
+    "-p"
+    "protoscan"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "protoscan"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd protoscan \
+      --bash <(PROTOSCAN_COMPLETE=bash $out/bin/protoscan) \
+      --zsh <(PROTOSCAN_COMPLETE=zsh $out/bin/protoscan) \
+      --fish <(PROTOSCAN_COMPLETE=fish $out/bin/protoscan)
+    PROTOSCAN_GEN_MAN=$out/share/man/man1 $out/bin/protoscan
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
+    description = "Find the protobuf descriptors embedded in any file";
+    longDescription = ''
+      protoscan scans a file (an executable, a shared library, a firmware
+      image, an archive) for the protobuf FileDescriptorProto records it
+      embeds, prints each one's file name, and can write them out as .pb
+      files, which prototext decodes and reproto turns back into .proto
+      sources.
+    '';
+    homepage = "https://github.com/douzebis/prototools";
+    changelog = "https://github.com/douzebis/prototools/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ douzebis ];
+    mainProgram = "protoscan";
+    platforms = lib.platforms.unix;
+  };
+})
