From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentyrian2000: init at 2000.20250408
Date: Sun, 27 Sep 2026 17:22:47 +0000
Message-ID: <567565.patch.c37641af815a@nixpkgs.nixlore.dev>
In-Reply-To: <567565@nixpkgs.nixlore.dev>
References: <567565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567565/commits/c37641af815a0fdbed22d4cb681b85904c9fe2c2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentyrian2000/package.nix | 78 ++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/op/opentyrian2000/package.nix

diff --git a/pkgs/by-name/op/opentyrian2000/package.nix b/pkgs/by-name/op/opentyrian2000/package.nix
new file mode 100644
index 000000000000..dac0e6fd142e
--- /dev/null
+++ b/pkgs/by-name/op/opentyrian2000/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  SDL2,
+  SDL2_net,
+  fetchzip,
+  nix-update-script,
+  pkg-config,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opentyrian2000";
+  version = "2000.20250408";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "KScl";
+    repo = "opentyrian2000";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UFD2Lvx74lUJXwn0ht+0jpPn6kKhjjLY2mP8SGPj0ok=";
+  };
+
+  data = fetchzip {
+    url = "https://www.camanis.net/tyrian/tyrian2000.zip";
+    hash = "sha256-KiYFsbiHtqQCJpXzKL5jyFS+Ho25unqaLGES8+Yj1Nw=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    SDL2
+    SDL2_net
+  ];
+
+  makeFlags = [
+    "prefix=${placeholder "out"}"
+    "OPENTYRIAN_VERSION=${finalAttrs.src.tag}"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/games/opentyrian2000
+    cp -r ${finalAttrs.data}/* $out/share/games/opentyrian2000/
+  '';
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  enableParallelBuilding = true;
+  versionCheckKeepEnvironment = [ "HOME" ];
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = ''Open source port of the game "Tyrian 2000"'';
+    homepage = "https://github.com/KScl/opentyrian2000";
+    changelog = "https://github.com/KScl/opentyrian2000/releases/tag/${finalAttrs.src.tag}";
+    license =
+      with lib.licenses;
+      AND [
+        gpl2Plus # opentyrian2000
+        unfree # First-party assets we bundle
+      ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      iedame
+      keenanweaver
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "opentyrian2000";
+  };
+})
