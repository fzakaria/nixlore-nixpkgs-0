From: "Maxim Moskalets" <Maxim.Moskalets@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yamusic: init at 0.16.0
Date: Wed, 25 Nov 2026 20:59:41 +0000
Message-ID: <593278.patch.e79748940b8c@nixpkgs.nixlore.dev>
In-Reply-To: <593278@nixpkgs.nixlore.dev>
References: <593278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593278/commits/e79748940b8cc48880e13614f8f30172b3d1b153
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yamusic/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ya/yamusic/package.nix

diff --git a/pkgs/by-name/ya/yamusic/package.nix b/pkgs/by-name/ya/yamusic/package.nix
new file mode 100644
index 000000000000..249081704ffe
--- /dev/null
+++ b/pkgs/by-name/ya/yamusic/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  taglib,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yamusic";
+  version = "0.16.0";
+
+  src = fetchFromGitHub {
+    owner = "andfriden";
+    repo = "YaMusic";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-C4Cd0F+jSYOfuIoed8bDYqGJJqQ7M4b0eYBdop4/J9o=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtmultimedia
+    taglib
+  ];
+
+  cmakeFlags = [ "-DBUILD_WITH_QT_DEPLOYMENT=OFF" ];
+
+  meta = {
+    description = "Unofficial desktop client for Yandex Music";
+    homepage = "https://github.com/andfriden/YaMusic";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.maxmosk ];
+  };
+})
