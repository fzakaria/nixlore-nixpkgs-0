From: "guilherme-n-l" <acc.guilhermenl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xdcc-cli: init at 0.1.0
Date: Wed, 23 Jul 2025 16:49:07 +0000
Message-ID: <427799.patch.05c9cbdbc5d7@nixpkgs.nixlore.dev>
In-Reply-To: <427799@nixpkgs.nixlore.dev>
References: <427799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427799/commits/05c9cbdbc5d7f338b2327a0ce9c6d3aa82a4efbb
X-GitHub-Login: guilherme-n-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xdcc-cli: parameter shortcuts + nix-update-script
---
 pkgs/by-name/xd/xdcc-cli/package.nix | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/xd/xdcc-cli/package.nix

diff --git a/pkgs/by-name/xd/xdcc-cli/package.nix b/pkgs/by-name/xd/xdcc-cli/package.nix
new file mode 100644
index 000000000000..4997f9f44467
--- /dev/null
+++ b/pkgs/by-name/xd/xdcc-cli/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "xdcc-cli";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "jreiml";
+    repo = "xdcc-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rPMerxQLB+/S3FtM4e5lCk0yAOUtWRhA8debwxbqmNI=";
+  };
+
+  cargoHash = "sha256-qAQkKGyLEUR4Pf5KVjqBsdyFxsgD/docRWKrQsf7KVo=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool for downloading files using XDCC written in Rust";
+    homepage = "https://github.com/jreiml/xdcc-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guilhermenl ];
+    platforms = lib.platforms.unix;
+    mainProgram = "xdcc-cli";
+  };
+})
