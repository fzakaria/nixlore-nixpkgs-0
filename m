From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octomon: init at 0.11.7
Date: Mon, 26 Oct 2026 09:45:36 +0000
Message-ID: <579161.patch.e02467466138@nixpkgs.nixlore.dev>
In-Reply-To: <579161@nixpkgs.nixlore.dev>
References: <579161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579161/commits/e024674661381f6b81a2d1e679e838a334216e97
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octomon/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/oc/octomon/package.nix

diff --git a/pkgs/by-name/oc/octomon/package.nix b/pkgs/by-name/oc/octomon/package.nix
new file mode 100644
index 000000000000..4f35a0b02e58
--- /dev/null
+++ b/pkgs/by-name/oc/octomon/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "octomon";
+  version = "0.11.7";
+
+  src = fetchFromGitHub {
+    owner = "securitypedant";
+    repo = "octomon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0VEUQecd3l808NCez2fAkXAUCRkqU/EBOt00alTxh4c=";
+  };
+
+  cargoHash = "sha256-HHD2wn55TR/1nOaI64oEXnxWeZuVVnPoIvmGlON861Q=";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Btop-style terminal network monitor: latency, bandwidth, and Wi-Fi signal";
+    homepage = "https://github.com/securitypedant/octomon";
+    changelog = "https://github.com/securitypedant/octomon/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ tbutter ];
+    mainProgram = "octomon";
+  };
+})
