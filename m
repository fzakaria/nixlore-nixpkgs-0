From: "Florentin Eckl" <ecklf@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lumen: init at 2.19.0
Date: Wed, 28 Jan 2026 08:41:05 +0000
Message-ID: <484661.patch.80742b986112@nixpkgs.nixlore.dev>
In-Reply-To: <484661@nixpkgs.nixlore.dev>
References: <484661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484661/commits/80742b986112aa215952983cf19d8c9c30ec564d
X-GitHub-Login: ecklf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lumen/package.nix | 61 +++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/lu/lumen/package.nix

diff --git a/pkgs/by-name/lu/lumen/package.nix b/pkgs/by-name/lu/lumen/package.nix
new file mode 100644
index 000000000000..4f07d3462353
--- /dev/null
+++ b/pkgs/by-name/lu/lumen/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  perl,
+  openssl,
+  stdenv,
+  apple-sdk_15,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lumen";
+  version = "2.19.0";
+
+  src = fetchFromGitHub {
+    owner = "jnsahaj";
+    repo = "lumen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YXT6nQ1TtizbO7Gcas10yuY6XJJmeFLUeSoepEizb5Q=";
+  };
+
+  cargoHash = "sha256-ux8OaAyffjD801yoyyfq6eCBlNhq/gXh7caJ7L5fGjE=";
+
+  nativeBuildInputs = [
+    pkg-config
+    perl
+  ];
+
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_15
+  ];
+
+  checkFlags = [
+    # These tests require a git repository
+    "--skip=vcs::git::tests::test_get_merge_base_returns_ancestor"
+    "--skip=vcs::git::tests::test_working_copy_parent_ref_returns_head"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool for AI-powered git commit messages, diff summaries, and code explanations";
+    homepage = "https://github.com/jnsahaj/lumen";
+    changelog = "https://github.com/jnsahaj/lumen/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ecklf ];
+    mainProgram = "lumen";
+  };
+})
