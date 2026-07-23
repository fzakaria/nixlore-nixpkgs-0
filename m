From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] purefetch: init at 0.2.7
Date: Thu, 23 Jul 2026 21:19:42 +0000
Message-ID: <545037.patch.5b86f73d01e9@nixpkgs.nixlore.dev>
In-Reply-To: <545037@nixpkgs.nixlore.dev>
References: <545037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545037/commits/5b86f73d01e98c860ee4910f792601803b32d233
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

System information tool written in Rust without crate dependencies, using raw syscalls on Linux and libSystem FFI on macOS.

https://github.com/ooonea/purefetch

Assisted-by: Claude Code (Claude Fable 5)
Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/pu/purefetch/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/pu/purefetch/package.nix

diff --git a/pkgs/by-name/pu/purefetch/package.nix b/pkgs/by-name/pu/purefetch/package.nix
new file mode 100644
index 000000000000..f8d58adc50aa
--- /dev/null
+++ b/pkgs/by-name/pu/purefetch/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "purefetch";
+  version = "0.2.7";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ooonea";
+    repo = "purefetch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-twbeC5Glr3pLeJ/uO0TvdEcGbQvdGRyetV5oo+jXZT8=";
+  };
+
+  cargoHash = "sha256-kCT8izEcOVEGinyokeDH8ea3Qi5QEZPB+0R4tjkLpqg=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast, fastfetch-style system information tool written entirely in Rust with zero dependencies";
+    homepage = "https://github.com/ooonea/purefetch";
+    changelog = "https://github.com/ooonea/purefetch/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license =
+      with lib.licenses;
+      AND [
+        (OR [
+          mit
+          asl20
+        ])
+        cc-by-40
+        cc-by-sa-30
+        cc-by-sa-40
+        gpl3Plus
+      ];
+    mainProgram = "purefetch";
+    maintainers = with lib.maintainers; [ ooonea ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
