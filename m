From: "surajklmn" <surajbhattarai339@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sung: init at 0.12.0
Date: Sun, 20 Sep 2026 14:57:23 +0000
Message-ID: <565260.patch.82162b447080@nixpkgs.nixlore.dev>
In-Reply-To: <565260@nixpkgs.nixlore.dev>
References: <565260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565260/commits/82162b44708005e56497395b2c09181e111b30b1
X-GitHub-Login: surajklmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  |  6 +++
 pkgs/by-name/su/sung/package.nix | 93 ++++++++++++++++++++++++++++++++
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/su/sung/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 14ad20ca1d17..4e61c511c6b7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28078,6 +28078,12 @@
     githubId = 187109;
     name = "Bjarki Ágúst Guðmundsson";
   };
+  surajklmn = {
+    email = "hello@surajb.info.np";
+    github = "surajklmn";
+    githubId = 30106169;
+    name = "Suraj Bhattarai";
+  };
   surfaceflinger = {
     email = "nat@nekopon.pl";
     github = "surfaceflinger";
diff --git a/pkgs/by-name/su/sung/package.nix b/pkgs/by-name/su/sung/package.nix
new file mode 100644
index 000000000000..d2646bb8d753
--- /dev/null
+++ b/pkgs/by-name/su/sung/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  qt6,
+  ffmpeg,
+  nodejs,
+  python3,
+  testers,
+  unstableGitUpdater,
+}:
+
+let
+  pythonEnv = python3.withPackages (
+    ps: with ps; [
+      ytmusicapi
+      yt-dlp
+    ]
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sung";
+  version = "0.12.0-unstable-2026-09-20";
+
+  src = fetchFromGitHub {
+    owner = "yappologistic";
+    repo = "Sung";
+    rev = "589cb6fa17b579e4400e73a0df9a3547cb8ce8dc";
+    hash = "sha256-uhdEKlpb9zZ8Ecw2TwVekHQBB4jS18zVm+Go7OLkS7M=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtmultimedia
+    qt6.qtsvg
+    qt6.qtwayland
+    qt6.qtimageformats
+    ffmpeg
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_TESTING=OFF"
+    "-DSUNG_DIAGNOSTICS=OFF"
+  ];
+
+  preFixup = ''
+    qtWrapperArgs+=(
+      --prefix PATH : ${
+        lib.makeBinPath [
+          nodejs
+          ffmpeg
+        ]
+      }
+      --set SUNG_PYTHON "${pythonEnv}/bin/python3"
+      --set SUNG_HELPER "$out/lib/sung/catalog.py"
+    )
+  '';
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "QT_QPA_PLATFORM=offscreen sung --version";
+      version = "0.12.0";
+    };
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = {
+    description = "Native Material 3 music player for Linux";
+    homepage = "https://github.com/yappologistic/Sung";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "sung";
+    maintainers = with lib.maintainers; [ surajklmn ];
+  };
+})
