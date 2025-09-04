From: "Jose Colomer" <joseluis.colomer@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zuban: init at 0.0.21
Date: Thu, 04 Sep 2025 12:05:00 +0000
Message-ID: <440133.patch.76f5eebb27c4@nixpkgs.nixlore.dev>
In-Reply-To: <440133@nixpkgs.nixlore.dev>
References: <440133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440133/commits/76f5eebb27c46cf92e2db8b3e326e027c36dd963
X-GitHub-Login: mcjocobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zu/zuban/package.nix | 47 +++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/zu/zuban/package.nix

diff --git a/pkgs/by-name/zu/zuban/package.nix b/pkgs/by-name/zu/zuban/package.nix
new file mode 100644
index 000000000000..d4020ac6d837
--- /dev/null
+++ b/pkgs/by-name/zu/zuban/package.nix
@@ -0,0 +1,47 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zuban";
+
+  version = "0.0.21";
+
+  src = fetchFromGitHub {
+    owner = "zubanls";
+    repo = "zuban";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-llAJwqJmOtauA7pi7dYZhVH0yFBNN65q2y8ecc9hAJY=";
+  };
+
+  buildAndTestSubdir = "crates/zuban";
+
+  cargoHash = "sha256-sZFc+kjerR7a6JzVb0zQXCfYuJVNnoYUihgLd3qrDLM=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Mypy-compatible Python Language Server built in Rust";
+    homepage = "https://zubanls.com";
+    # There's no changelog file yet, but they post updates on their blog.
+    changelog = "https://zubanls.com/blog/";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      mcjocobe
+    ];
+    platforms = lib.platforms.all;
+    mainProgram = "zuban";
+  };
+})
