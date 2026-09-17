From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shuck: init at 0.2.3
Date: Thu, 17 Sep 2026 14:44:40 +0000
Message-ID: <564243.patch.47ab52340cb8@nixpkgs.nixlore.dev>
In-Reply-To: <564243@nixpkgs.nixlore.dev>
References: <564243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564243/commits/47ab52340cb8c5e49688f9d83eb5f7f829b7f22a
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shuck/package.nix | 66 +++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/sh/shuck/package.nix

diff --git a/pkgs/by-name/sh/shuck/package.nix b/pkgs/by-name/sh/shuck/package.nix
new file mode 100644
index 000000000000..a62aa0d7dfb7
--- /dev/null
+++ b/pkgs/by-name/sh/shuck/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "shuck";
+  version = "0.2.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ewhauser";
+    repo = "shuck";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TOO3GfKv9D0einHOHsy5p9034TpJpcQFaJPWYwZmIVU=";
+  };
+
+  cargoHash = "sha256-XoXnOE9jyhm6kJ0693CJ8PE4/1Sn+fyv0nLs2GG+J6M=";
+
+  cargoBuildFlags = [
+    "--package"
+    "shuck-cli"
+  ];
+
+  cargoTestFlags = [
+    "--package"
+    "shuck-cli"
+  ];
+
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Watch-mode test is timing sensitive and fails in the sandbox
+    "--skip"
+    "check_watch_reruns_when_files_change"
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--use-github-releases"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Shell script linter, formatter, and language server";
+    downloadPage = "https://github.com/ewhauser/shuck";
+    homepage = "https://ewhauser.github.io/shuck/";
+    changelog = "https://github.com/ewhauser/shuck/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      kachick
+    ];
+    mainProgram = "shuck";
+    platforms = with lib.platforms; unix ++ windows;
+  };
+})
