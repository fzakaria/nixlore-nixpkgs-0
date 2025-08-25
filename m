From: "MultisampledNight" <contact@multisamplednight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocrs: init at 0.10.4
Date: Mon, 25 Aug 2025 18:37:43 +0000
Message-ID: <436843.patch.8ebb80c2bb39@nixpkgs.nixlore.dev>
In-Reply-To: <436843@nixpkgs.nixlore.dev>
References: <436843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436843/commits/8ebb80c2bb3924b541cb505381e68d851ce486d7
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocrs/package.nix | 41 ++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/oc/ocrs/package.nix

diff --git a/pkgs/by-name/oc/ocrs/package.nix b/pkgs/by-name/oc/ocrs/package.nix
new file mode 100644
index 000000000000..69dda1b80904
--- /dev/null
+++ b/pkgs/by-name/oc/ocrs/package.nix
@@ -0,0 +1,41 @@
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
+  version = "0.10.4";
+
+  src = fetchFromGitHub {
+    owner = "robertknight";
+    repo = "ocrs";
+    tag = "ocrs-v${finalAttrs.version}";
+    hash = "sha256-P+nOSlbcetxwEuuv64lmUEUB8fpBLUPd96+YBzD86u4=";
+  };
+
+  cargoHash = "sha256-NA7NR2iV83UxJGlpBg6Zy+fMwe3WP8VQKi89lWWoN5c=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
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
+      multisn8
+    ];
+  };
+})
