From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocrs: init at 0.12.0
Date: Fri, 30 Jan 2026 22:02:08 +0000
Message-ID: <485481.patch.7afd064ec29d@nixpkgs.nixlore.dev>
In-Reply-To: <485481@nixpkgs.nixlore.dev>
References: <485481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485481/commits/7afd064ec29dada8b2f92d8c684a3c2d130db1c8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://github.com/robertknight/ocrs

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/oc/ocrs/package.nix | 39 ++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/oc/ocrs/package.nix

diff --git a/pkgs/by-name/oc/ocrs/package.nix b/pkgs/by-name/oc/ocrs/package.nix
new file mode 100644
index 000000000000..0cf5be2214e6
--- /dev/null
+++ b/pkgs/by-name/oc/ocrs/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ocrs";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "robertknight";
+    repo = "ocrs";
+    tag = "ocrs-v${finalAttrs.version}";
+    hash = "sha256-MHtMuUAFxfbbXI7jkS9mHbap9TbSmSilekFnSaI76Ac=";
+  };
+
+  cargoHash = "sha256-zYXhXGEWapAsEav3wpc17VWT8glFkys3BERCmhsUkZk=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Library and tool for OCR, extracting text from images";
+    homepage = "https://github.com/robertknight/ocrs";
+    mainProgram = "ocrs";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      ethancedwards8
+    ];
+  };
+})
