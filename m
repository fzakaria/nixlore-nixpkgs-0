From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catacombgl: init at 0.5.7-beta
Date: Fri, 20 Nov 2026 02:30:02 +0000
Message-ID: <590713.patch.5527402105b8@nixpkgs.nixlore.dev>
In-Reply-To: <590713@nixpkgs.nixlore.dev>
References: <590713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590713/commits/5527402105b803b72d2e8c6f1b89163fd4c90a3f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catacombgl/package.nix | 92 ++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/ca/catacombgl/package.nix

diff --git a/pkgs/by-name/ca/catacombgl/package.nix b/pkgs/by-name/ca/catacombgl/package.nix
new file mode 100644
index 000000000000..6bafd9688b52
--- /dev/null
+++ b/pkgs/by-name/ca/catacombgl/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  SDL2,
+  cmake,
+  copyDesktopItems,
+  ctestCheckHook,
+  gtest,
+  icoutils,
+  libGL,
+  makeDesktopItem,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "catacombgl";
+  version = "0.5.7-beta";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ArnoAnsems";
+    repo = "CatacombGL";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XoWbjx3aqUSj3iPI3nZq6+Ky2u4XorrffWTZKAToYkw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+    icoutils
+  ];
+
+  buildInputs = [
+    SDL2
+    libGL
+  ];
+
+  cmakeFlags = [ (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck) ];
+
+  doCheck = true;
+  nativeCheckInputs = [ ctestCheckHook ];
+  checkInputs = [ gtest ];
+
+  postInstall = ''
+    for size in 16 24 32 48 128; do
+      mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
+      icotool --extract --width $size \
+        --output $out/share/icons/hicolor/''${size}x''${size}/apps/catacombgl.png \
+        $src/res/win/CatacombGL.ico
+    done
+  '';
+
+  ctestFlags = [
+    "--test-dir"
+    "src/Test"
+    "--no-tests=error"
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "catacombgl";
+      categories = [
+        "Game"
+        "ActionGame"
+      ];
+      comment = "Source port of Catacomb 3-D and the Catacomb Adventure Series";
+      desktopName = "CatacombGL";
+      exec = "CatacombGL";
+      icon = "catacombgl";
+    })
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version"
+      "unstable"
+    ];
+  };
+
+  meta = {
+    description = "Source port of Catacomb 3-D and the Catacomb Adventure Series with OpenGL rendering";
+    homepage = "https://github.com/ArnoAnsems/CatacombGL";
+    changelog = "https://github.com/ArnoAnsems/CatacombGL/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.linux;
+    mainProgram = "CatacombGL";
+  };
+})
