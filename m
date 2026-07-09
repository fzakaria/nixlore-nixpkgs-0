From: "stevelr" <stevelr.git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] basil: init at 0.7.1
Date: Thu, 09 Jul 2026 02:09:14 +0000
Message-ID: <539789.patch.f743d69956d4@nixpkgs.nixlore.dev>
In-Reply-To: <539789@nixpkgs.nixlore.dev>
References: <539789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539789/commits/f743d69956d4c3061cc6e06531c0fa96d3e1ab72
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: stevelr <stevelr.git@pm.me>

AI Disclosures for basil:
Assisted-by: Claude Code (Claude Fable 5)
Assisted-by: Claude Code (Claude Opus 4.8)
Assisted-by: OpenAI Codex (gpt-5.5)

All code was reviewed and tested by me.

Signed-off-by: stevelr <stevelr.git@pm.me>
---
 pkgs/by-name/ba/basil/package.nix | 85 +++++++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/ba/basil/package.nix

diff --git a/pkgs/by-name/ba/basil/package.nix b/pkgs/by-name/ba/basil/package.nix
new file mode 100644
index 000000000000..47a6b1813313
--- /dev/null
+++ b/pkgs/by-name/ba/basil/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  buildPackages,
+  cacert,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  protobuf,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "basil";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "openbasil";
+    repo = "basil";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2ODBl5s8r4iGfGMg8StnIPMsEQhiUR8wEnzQWNieg3Q=";
+  };
+
+  cargoHash = "sha256-g0orXGEK3JiTboPtrtJuEZKxf3n2R6vppD6W5StifTk=";
+
+  # Build only the two shipped binaries, plus the xtask helper that renders
+  # their man pages. xtask is removed again in postInstall — it is a build
+  # tool, not part of the distribution.
+  cargoBuildFlags = [
+    "-p"
+    "basil-bin"
+    "-p"
+    "basil-nats-bridge"
+    "-p"
+    "xtask"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    protobuf
+  ];
+
+  env = {
+    PROTOC = lib.getExe' protobuf "protoc";
+    PROTOC_INCLUDE = "${protobuf}/include";
+    # The test suite builds reqwest clients whose platform verifier loads the
+    # OS CA trust store even for tests that never touch the network; the
+    # build sandbox has no /etc/ssl, so point at nixpkgs' bundle.
+    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+  };
+
+  # install man pages and shell completions
+  postInstall =
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      mkdir -p $out/share/man/man1
+      ${emulator} $out/bin/xtask -o $out/share/man/man1
+      rm $out/bin/xtask
+
+      installShellCompletion --cmd basil \
+        --bash <(${emulator} $out/bin/basil completions bash)  \
+        --zsh <(${emulator} $out/bin/basil completions zsh) \
+        --fish <(${emulator} $out/bin/basil completions fish)
+    '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Host-local secrets broker that keeps keys in the backend, used in place";
+    homepage = "https://github.com/openbasil/basil";
+    changelog = "https://github.com/openbasil/basil/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ stevelr ];
+    mainProgram = "basil";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
