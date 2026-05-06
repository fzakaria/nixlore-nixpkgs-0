From: "Bart Waardenburg" <bart@waardenburg.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fallow: init at 2.101.0
Date: Wed, 06 May 2026 09:36:37 +0000
Message-ID: <517241.patch.6d177ef71f93@nixpkgs.nixlore.dev>
In-Reply-To: <517241@nixpkgs.nixlore.dev>
References: <517241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517241/commits/6d177ef71f93c6b67850b9219a9dca916639c98e
X-GitHub-Login: BartWaardenburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fallow/package.nix | 80 ++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/fa/fallow/package.nix

diff --git a/pkgs/by-name/fa/fallow/package.nix b/pkgs/by-name/fa/fallow/package.nix
new file mode 100644
index 000000000000..f90232c27085
--- /dev/null
+++ b/pkgs/by-name/fa/fallow/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitMinimal,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fallow";
+  version = "2.101.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fallow-rs";
+    repo = "fallow";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NrEyMOkutqBmJ6g/t3QWNvhjlxYmH7/lWOeoLRarKIk=";
+  };
+
+  cargoHash = "sha256-DDVyKPF0w3Zzg491Pxmq5aMxosJ6y4fV5IjzoskvhGI=";
+
+  # Build the three user-facing binaries: the CLI, the language server, and the
+  # MCP server. Editor and agent integrations launch `fallow-lsp` and
+  # `fallow-mcp` directly, so a system package that ships only the CLI cannot
+  # wire them up. The build is scoped to these bins because crates/cli also
+  # produces internal helper binaries (stub_sidecar, fallow-schema-emit) that
+  # are not part of the public interface.
+  cargoBuildFlags = [
+    "--bin"
+    "fallow"
+    "--bin"
+    "fallow-lsp"
+    "--bin"
+    "fallow-mcp"
+  ];
+
+  # Keep the check phase on the CLI crate, which exercises the shared analysis
+  # core. Its integration tests create temporary fixture projects and expect
+  # Git discovery to find a parent repository for hotspot analysis (see
+  # preCheck).
+  cargoTestFlags = [
+    "-p"
+    "fallow-cli"
+  ];
+
+  nativeCheckInputs = [
+    gitMinimal
+  ];
+
+  preCheck = ''
+    # Some integration tests create temporary fixture projects and expect Git
+    # discovery to find a parent repository for hotspot analysis.
+    git init "$TMPDIR"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
+
+  # versionCheckHook only covers mainProgram; confirm the language server and
+  # MCP server were installed and are runnable too.
+  postInstallCheck = ''
+    $out/bin/fallow-lsp --version
+    $out/bin/fallow-mcp --version
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rust-native codebase intelligence for TypeScript and JavaScript";
+    homepage = "https://docs.fallow.tools";
+    changelog = "https://github.com/fallow-rs/fallow/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bartwaardenburg ];
+    mainProgram = "fallow";
+  };
+})
