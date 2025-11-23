From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jarl: init at 0.1.2
Date: Sun, 23 Nov 2025 21:26:47 +0000
Message-ID: <464385.patch.fab0e5be3bcf@nixpkgs.nixlore.dev>
In-Reply-To: <464385@nixpkgs.nixlore.dev>
References: <464385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464385/commits/fab0e5be3bcf99768c84c143c12b2e23a7e81477
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jarl/package.nix | 56 ++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ja/jarl/package.nix

diff --git a/pkgs/by-name/ja/jarl/package.nix b/pkgs/by-name/ja/jarl/package.nix
new file mode 100644
index 000000000000..9d6627c331b0
--- /dev/null
+++ b/pkgs/by-name/ja/jarl/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "jarl";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "etiennebacher";
+    repo = "jarl";
+    tag = finalAttrs.version;
+    hash = "sha256-ioX2Vh/uQ+VT/gra+DruG0tMOiobEkbcioeucJHBLfQ=";
+  };
+
+  postPatch = ''
+    # Nix sandbox uses build/.tmp as temp dir
+    substituteInPlace crates/jarl/tests/integration/helpers/command_ext.rs \
+    --replace-fail '(?:/private)?/(?:tmp|var/folders/[^/]+/[^/]+/T)/' \
+                   '(?:/nix)?/(?:build)/(?:nix[\-0-9]+/)?'
+  '';
+
+  cargoHash = "sha256-QdOd/l3FNMaVahGo35hdOMel2GDYcf8ZctkwG00KiNM=";
+
+  # Don't run integration_tests for jarl-lsp, because it doesn't see
+  # the CARGO_BIN_EXE_jarl env var even if exported in preCheck
+  cargoTestFlags = [
+    "--lib"
+    "--bins"
+    "--test integration"
+    # "--test integration_tests"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  postInstall = ''
+    rm $out/bin/xtask_codegen
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Just another R linter";
+    homepage = "https://jarl.etiennebacher.com";
+    changelog = "https://jarl.etiennebacher.com/changelog";
+    mainProgram = "jarl";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kupac ];
+  };
+})
