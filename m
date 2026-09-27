From: "Harry-kp" <chaudharyharshit9@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vortix: init at 0.5.2
Date: Sun, 27 Sep 2026 17:29:22 +0000
Message-ID: <567566.patch.2eaa5b0361c1@nixpkgs.nixlore.dev>
In-Reply-To: <567566@nixpkgs.nixlore.dev>
References: <567566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567566/commits/2eaa5b0361c1e6fd00948b8a0946500e8864a1ca
X-GitHub-Login: Harry-kp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/vo/vortix/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/vo/vortix/package.nix

diff --git a/pkgs/by-name/vo/vortix/package.nix b/pkgs/by-name/vo/vortix/package.nix
new file mode 100644
index 000000000000..2051ba7d16f3
--- /dev/null
+++ b/pkgs/by-name/vo/vortix/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "vortix";
+  version = "0.5.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Harry-kp";
+    repo = "vortix";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-t4cxp8AcDTxb503Kwr6I0WVlxRktzStPjTFRwEk7ifo=";
+  };
+
+  cargoHash = "sha256-U5LZ6cGwazcu2V8WwaAAjF/W//WTe3GgnX4Js5AXzEU=";
+
+  cargoBuildFlags = [
+    "--package"
+    "vortix"
+  ];
+
+  # The test suite reads and writes the invoking user's config directory.
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Terminal UI for WireGuard and OpenVPN with multi-tunnel control, real-time telemetry, and leak guarding";
+    homepage = "https://github.com/Harry-kp/vortix";
+    changelog = "https://github.com/Harry-kp/vortix/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "vortix";
+    maintainers = with lib.maintainers; [ harry-kp ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
