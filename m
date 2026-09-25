From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] disktree: init at 0.9.1
Date: Fri, 25 Sep 2026 12:21:18 +0000
Message-ID: <566830.patch.c1aa2a583e37@nixpkgs.nixlore.dev>
In-Reply-To: <566830@nixpkgs.nixlore.dev>
References: <566830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566830/commits/c1aa2a583e37376f11d6e5145d597b676c9d28a8
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tobi/disktree

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/di/disktree/package.nix | 57 ++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/di/disktree/package.nix

diff --git a/pkgs/by-name/di/disktree/package.nix b/pkgs/by-name/di/disktree/package.nix
new file mode 100644
index 000000000000..0dc21dcd05bb
--- /dev/null
+++ b/pkgs/by-name/di/disktree/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  fontconfig,
+  freetype,
+  libxkbcommon,
+  vulkan-loader,
+  stdenv,
+  wayland,
+  xorg,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "disktree";
+  version = "0.9.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tobi";
+    repo = "disktree";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-B5gMkZ0LlcOGb0P1uYGaALD+QXmnfbrRZWwqbU2NrVk=";
+  };
+
+  cargoHash = "sha256-op6c26/F+m7dUCCaPEIBrU21P6muW8gU6sHt8LDG4f8=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+    libxkbcommon
+    vulkan-loader
+  ]
+  ++ lib.optionals stdenv.isLinux [
+    wayland
+    xorg.libX11
+    xorg.libxcb
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A treemap for finding and removing what fills your disk, for Omarchy. Rust + GPUI";
+    homepage = "https://github.com/tobi/disktree";
+    changelog = "https://github.com/tobi/disktree/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "disktree";
+  };
+})
