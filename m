From: "cybardev" <50134239+cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-xet: init at 0.2.0
Date: Wed, 10 Dec 2025 19:54:00 +0000
Message-ID: <469690.patch.02d113655481@nixpkgs.nixlore.dev>
In-Reply-To: <469690@nixpkgs.nixlore.dev>
References: <469690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469690/commits/02d113655481ade5db423bd93d7d875c53716ca8
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-xet/package.nix | 60 +++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-xet/package.nix

diff --git a/pkgs/by-name/gi/git-xet/package.nix b/pkgs/by-name/gi/git-xet/package.nix
new file mode 100644
index 000000000000..a24bb7114a98
--- /dev/null
+++ b/pkgs/by-name/gi/git-xet/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+  pkg-config,
+  openssl,
+  zlib,
+  git,
+  git-lfs,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "git-xet";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "huggingface";
+    repo = "xet-core";
+    tag = "git-xet-v${finalAttrs.version}";
+    hash = "sha256-XnCp9Dt4isFsT124ZVA/ID5y9l4bCSBQRrqrIPpv5Ow=";
+  };
+
+  cargoHash = "sha256-0xUik5zHO4T2PjFXrA0XHuy2892piE5Kiw2pcpa7xdY=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    zlib
+  ];
+
+  # Build only the git_xet package
+  buildAndTestSubdir = "git_xet";
+
+  nativeCheckInputs = [
+    git
+    git-lfs
+  ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Git LFS plugin that uploads and downloads using the Xet protocol";
+    homepage = "https://github.com/huggingface/xet-core/blob/main/git_xet/README.md";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "git-xet";
+    maintainers = with lib.maintainers; [
+      cybardev
+    ];
+  };
+})
