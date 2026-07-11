From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] objdiff: init at 3.7.3
Date: Sat, 11 Jul 2026 15:03:19 +0000
Message-ID: <540778.patch.8a30c71df5d5@nixpkgs.nixlore.dev>
In-Reply-To: <540778@nixpkgs.nixlore.dev>
References: <540778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540778/commits/8a30c71df5d52281b392c35c9a2dc5d634456f23
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/encounter/objdiff

Assisted-by: nix-init
---
 pkgs/by-name/ob/objdiff/package.nix | 63 +++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ob/objdiff/package.nix

diff --git a/pkgs/by-name/ob/objdiff/package.nix b/pkgs/by-name/ob/objdiff/package.nix
new file mode 100644
index 000000000000..488964f131ba
--- /dev/null
+++ b/pkgs/by-name/ob/objdiff/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  protobuf,
+  fontconfig,
+  freetype,
+  libxkbcommon,
+  openssl,
+  vulkan-loader,
+  stdenv,
+  wayland,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "objdiff";
+  version = "3.7.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "encounter";
+    repo = "objdiff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2Rzoj8JXv9MOGRHWiIodaBbP8ID+8RFJFuB3hzrodh8=";
+  };
+
+  cargoHash = "sha256-Z9vyUj35nrHuUoOYM54RLCn7CzcQ6k3A6FsDYKCVqVM=";
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+    libxkbcommon
+    openssl
+    vulkan-loader
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wayland
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Local diffing tool for decompilation projects";
+    homepage = "https://github.com/encounter/objdiff";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
+    mainProgram = "objdiff";
+  };
+})
