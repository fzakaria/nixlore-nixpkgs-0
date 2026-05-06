From: "airRnot1106" <62370527+airRnot1106@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cell: init at 0.5.0
Date: Wed, 06 May 2026 12:20:53 +0000
Message-ID: <517295.patch.120c3b005b4e@nixpkgs.nixlore.dev>
In-Reply-To: <517295@nixpkgs.nixlore.dev>
References: <517295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517295/commits/120c3b005b4efc9edd3e9231ffbc17d37e4088e1
X-GitHub-Login: airRnot1106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cell/package.nix | 36 ++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ce/cell/package.nix

diff --git a/pkgs/by-name/ce/cell/package.nix b/pkgs/by-name/ce/cell/package.nix
new file mode 100644
index 000000000000..191570862f2b
--- /dev/null
+++ b/pkgs/by-name/ce/cell/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cell";
+  version = "0.5.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "garritfra";
+    repo = "cell";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-J13D46ttG7KlePyFZYxqjaMF7ZR5m3nTJ8/GLm4VH5o=";
+  };
+
+  cargoHash = "sha256-ZQXyt/hL6wamGrFvmrShoUCTSGAo8V5CuejAzO5oCuU=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast terminal spreadsheet editor with Vim keybindings";
+    homepage = "https://github.com/garritfra/cell";
+    changelog = "https://github.com/garritfra/cell/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ airrnot ];
+    mainProgram = "cell";
+  };
+})
