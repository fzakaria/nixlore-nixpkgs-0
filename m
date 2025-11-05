From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duat: init at 0.7.2
Date: Wed, 05 Nov 2025 03:54:51 +0000
Message-ID: <458714.patch.a494f3723eb1@nixpkgs.nixlore.dev>
In-Reply-To: <458714@nixpkgs.nixlore.dev>
References: <458714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458714/commits/a494f3723eb1b7f61e81e5c97d0e3b6dd218eec6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duat/package.nix | 34 ++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/du/duat/package.nix

diff --git a/pkgs/by-name/du/duat/package.nix b/pkgs/by-name/du/duat/package.nix
new file mode 100644
index 000000000000..f59c9156fe95
--- /dev/null
+++ b/pkgs/by-name/du/duat/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "duat";
+  version = "0.7.7";
+
+  src = fetchFromGitHub {
+    owner = "AhoyISki";
+    repo = "duat";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Q8HeUN6JeT0OktOrmX3/ohUxCUvbEnlYKukFmtuuA44=";
+  };
+
+  cargoHash = "sha256-Wv2EdOGGsDqdXLvqyZ1sExqTlF+hHYEJu+RON7Ge398=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern and customizable text editor, built and configured in Rust";
+    homepage = "https://github.com/AhoyISki/duat";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "duat";
+  };
+})
