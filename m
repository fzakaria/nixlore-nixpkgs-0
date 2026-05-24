From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oshu: init at 2.0.3
Date: Sun, 24 May 2026 18:34:11 +0000
Message-ID: <523713.patch.37e17c1e2986@nixpkgs.nixlore.dev>
In-Reply-To: <523713@nixpkgs.nixlore.dev>
References: <523713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523713/commits/37e17c1e2986d3adb3d242d08e06e588917333f6
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oshu/package.nix | 67 ++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/os/oshu/package.nix

diff --git a/pkgs/by-name/os/oshu/package.nix b/pkgs/by-name/os/oshu/package.nix
new file mode 100644
index 000000000000..0cd6b1d99a36
--- /dev/null
+++ b/pkgs/by-name/os/oshu/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  SDL2,
+  SDL2_image,
+  ffmpeg,
+  cairo,
+  pango,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "oshu";
+  version = "2.0.3";
+
+  src = fetchFromGitHub {
+    owner = "fmang";
+    repo = "oshu";
+    tag = finalAttrs.version;
+    hash = "sha256-bVMEhaSaLtlxkPnu3rtue6Ov5m+8ymteBRLnWVv0YEI=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    versionCheckHook
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_image
+    ffmpeg
+    cairo
+    pango
+  ];
+
+  cmakeFlag = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DOSHU_DEFAULT_SKIN=minimal"
+  ];
+
+  doCheck = true;
+  checkTarget = "check";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight osu! client for Linux and low-end systems";
+    homepage = "https://github.com/fmang/oshu";
+    mainProgram = "oshu";
+    changelog = "https://github.com/fmang/oshu/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
