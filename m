From: "DerGrumpf" <phil.keier@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icebreaker-chat: init at 2026.2
Date: Sat, 01 Aug 2026 10:11:21 +0000
Message-ID: <548036.patch.802758f3a677@nixpkgs.nixlore.dev>
In-Reply-To: <548036@nixpkgs.nixlore.dev>
References: <548036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548036/commits/802758f3a677cd6345c81feeb943815ee8f383f0
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (claude-sonnet-5)
---
 pkgs/by-name/ic/icebreaker-chat/package.nix | 70 +++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ic/icebreaker-chat/package.nix

diff --git a/pkgs/by-name/ic/icebreaker-chat/package.nix b/pkgs/by-name/ic/icebreaker-chat/package.nix
new file mode 100644
index 000000000000..91dc8a643c54
--- /dev/null
+++ b/pkgs/by-name/ic/icebreaker-chat/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  cmake,
+  nix-update-script,
+  libxkbcommon,
+  vulkan-loader,
+  wayland,
+  libxi,
+  libxcursor,
+  libx11,
+  libxcb,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "icebreaker-chat";
+  version = "2026.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hecrj";
+    repo = "icebreaker";
+    tag = finalAttrs.version;
+    hash = "sha256-2CW8GhYEJgW/2PNCS3fp1OlwtN6+wL2gCV9404gBaUk=";
+  };
+
+  cargoHash = "sha256-2VcZvL0HPdbkOxKTY4rnDl42hXFmvXG8Ua6cEa/MBCE=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    libxkbcommon
+    vulkan-loader
+    wayland
+    libx11
+    libxcursor
+    libxi
+    libxcb
+  ];
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux (
+    let
+      rpath = lib.makeLibraryPath [
+        wayland
+        vulkan-loader
+        libxkbcommon
+      ];
+    in
+    ''
+      patchelf --set-rpath "$(patchelf --print-rpath $out/bin/icebreaker):${rpath}" $out/bin/icebreaker
+    ''
+  );
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Local AI chat app powered by Rust, iced, Hugging Face, and llama.cpp";
+    homepage = "https://github.com/hecrj/icebreaker";
+    changelog = "https://github.com/hecrj/icebreaker/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ DerGrumpf ];
+    mainProgram = "icebreaker";
+    platforms = lib.platforms.unix;
+  };
+})
