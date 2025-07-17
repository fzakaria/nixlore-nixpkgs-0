From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastfetch-rs: init at 0.1.7
Date: Thu, 17 Jul 2025 10:48:33 +0000
Message-ID: <426063.patch.253c652a0132@nixpkgs.nixlore.dev>
In-Reply-To: <426063@nixpkgs.nixlore.dev>
References: <426063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426063/commits/253c652a0132964d717811bcacd80e1ea9cc9254
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastfetch-rs/package.nix | 47 ++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/fa/fastfetch-rs/package.nix

diff --git a/pkgs/by-name/fa/fastfetch-rs/package.nix b/pkgs/by-name/fa/fastfetch-rs/package.nix
new file mode 100644
index 000000000000..f8c6c7a130f4
--- /dev/null
+++ b/pkgs/by-name/fa/fastfetch-rs/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fastfetch-rs";
+  version = "0.1.7";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "liberodark";
+    repo = "fastfetch-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jKIHs/PvUZIiSbs2HNBKx2x3LsMvdTbXvLFKuAUixq0=";
+  };
+
+  cargoHash = "sha256-vk76qIMxmm3fiIgo+0BF8GosNCAKrk3SJkhTqRQr9wI=";
+
+  postInstall = ''
+    mkdir -p $out/share/fastfetch-rs
+    cp -r src/logo/ascii $out/share/fastfetch-rs/logos
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Fast system information tool written in Rust inspired by fastfetch";
+    homepage = "https://github.com/liberodark/fastfetch-rs";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ liberodark ];
+    platforms = lib.platforms.linux;
+    mainProgram = "fastfetch-rs";
+  };
+})
