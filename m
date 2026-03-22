From: "Barrett Ruth" <br.barrettruth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimdoc-language-server: init at 0.1.1
Date: Sun, 22 Mar 2026 18:10:10 +0000
Message-ID: <502264.patch.ef68c92298e7@nixpkgs.nixlore.dev>
In-Reply-To: <502264@nixpkgs.nixlore.dev>
References: <502264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502264/commits/ef68c92298e7368b010ee9db60a02e720290c747
X-GitHub-Login: barrettruth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vi/vimdoc-language-server/package.nix     | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/vi/vimdoc-language-server/package.nix

diff --git a/pkgs/by-name/vi/vimdoc-language-server/package.nix b/pkgs/by-name/vi/vimdoc-language-server/package.nix
new file mode 100644
index 000000000000..696dba96ebd7
--- /dev/null
+++ b/pkgs/by-name/vi/vimdoc-language-server/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "vimdoc-language-server";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "barrettruth";
+    repo = "vimdoc-language-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4Uy9RUauRf9IjfykjrLRviKaMNX2fpmSdA/bvkYqgQY=";
+  };
+
+  cargoHash = "sha256-319K2fD8ae+MWgvNhmhgrD6syCDkO2FMgXr8z45CMr4=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Language server for vim help files";
+    homepage = "https://github.com/barrettruth/vimdoc-language-server";
+    changelog = "https://github.com/barrettruth/vimdoc-language-server/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ barrettruth ];
+    mainProgram = "vimdoc-language-server";
+  };
+})
