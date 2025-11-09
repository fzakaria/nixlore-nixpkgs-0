From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treemd: init at 0.1.2
Date: Sun, 09 Nov 2025 03:15:54 +0000
Message-ID: <459949.patch.29121bd2f0a0@nixpkgs.nixlore.dev>
In-Reply-To: <459949@nixpkgs.nixlore.dev>
References: <459949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459949/commits/29121bd2f0a0fa528c0116c2f9a74df9aa9966a0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/treemd/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/tr/treemd/package.nix

diff --git a/pkgs/by-name/tr/treemd/package.nix b/pkgs/by-name/tr/treemd/package.nix
new file mode 100644
index 000000000000..8b2344206f12
--- /dev/null
+++ b/pkgs/by-name/tr/treemd/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "treemd";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "Epistates";
+    repo = "treemd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PloG2eYelsp0Y3bG2ZNgSuwwPnKufBWwLW2TMQBGu1M=";
+  };
+
+  cargoHash = "sha256-jX2X90Kk8iAVVNm/r37v+0X1WSXje/GRr0Tv0ZzuwWI=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI/CLI markdown navigator with tree-based structural navigation";
+    homepage = "https://github.com/Epistates/treemd";
+    changelog = "https://github.com/Epistates/treemd/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "treemd";
+  };
+})
