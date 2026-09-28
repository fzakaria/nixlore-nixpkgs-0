From: "Athereo" <athereoandromeda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upmd: init at 0.2.7
Date: Mon, 28 Sep 2026 11:35:17 +0000
Message-ID: <567840.patch.c1c9a92f9878@nixpkgs.nixlore.dev>
In-Reply-To: <567840@nixpkgs.nixlore.dev>
References: <567840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567840/commits/c1c9a92f98785fd7ee01887c6922294a88c1a69c
X-GitHub-Login: AthereoAndromeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upmd/package.nix | 55 ++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/up/upmd/package.nix

diff --git a/pkgs/by-name/up/upmd/package.nix b/pkgs/by-name/up/upmd/package.nix
new file mode 100644
index 000000000000..4fcd82411ce4
--- /dev/null
+++ b/pkgs/by-name/up/upmd/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  python3,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "upmd";
+  version = "0.2.7";
+
+  dontConfigure = true;
+
+  nativeCheckInputs = [
+    # Needed for test:
+    # runner::tests::unix::test_python_state_capture_roundtrip
+    python3
+  ];
+
+  src = fetchFromGitHub {
+    owner = "rezigned";
+    repo = "upmd";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-NoxrbqhxVhV4HieqpzU5UpsLkisVKGc+yOSlxE7ywXk=";
+  };
+
+  cargoHash = "sha256-iv3eMQGMkzM7khOqjcudG+a/WzoJubqzum3m6ZWsgLs=";
+  cargoLock.outputHashes = {
+    "vt100-0.16.2" = "sha256-18opt/6FxwTx1CfWUEUm3QajujJvddBdvFDkRpopTtE=";
+  };
+
+  checkFlags = [
+    # FIXME: Skipped because NixOS is not guaranteed to have /bin/bash,
+    # which these tests rely on
+    #
+    # These tests pass in NixOS if /bin/bash is available
+    "--skip=runner::tests::unix::test_bin_attr_without_config"
+    "--skip=runner::tests::unix::test_bin_attr_takes_precedence_over_config"
+
+    # Failing (seems to fail due to non-interactive shell during nix build)
+    "--skip=apps::cli::app::tests::test_write_card_contains_code_and_separator"
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=v([\\d.]+)" ];
+  };
+
+  meta = {
+    description = "Run any code blocks in markdown from the terminal";
+    homepage = "http://upmd.dev/";
+    mainProgram = "upmd";
+    license = lib.licenses.mit;
+  };
+})
