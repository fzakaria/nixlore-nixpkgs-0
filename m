From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] e57inspector: init at 0.3.1
Date: Sun, 10 May 2026 14:57:58 +0000
Message-ID: <518719.patch.7c536cd2537d@nixpkgs.nixlore.dev>
In-Reply-To: <518719@nixpkgs.nixlore.dev>
References: <518719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518719/commits/7c536cd2537d9d8fac57edbed183a811c9c9db15
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e5/e57inspector/package.nix | 75 ++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/e5/e57inspector/package.nix

diff --git a/pkgs/by-name/e5/e57inspector/package.nix b/pkgs/by-name/e5/e57inspector/package.nix
new file mode 100644
index 000000000000..f8cdcf60ae0b
--- /dev/null
+++ b/pkgs/by-name/e5/e57inspector/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  xercesc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "e57inspector";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "sisakat";
+    repo = "e57inspector";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-McLPbvS7j+6UVEcQ34/ngGiCxsdF/Whs5wZt5cP2UkI=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  patches = [
+    # Support loading E57 files from CLI arguments,
+    # so we can use that in the NixOS VM test to load a sample file.
+    # Remove with next release (see https://github.com/sisakat/e57inspector/pull/8)
+    (fetchpatch {
+      name = "e57inspector-Allow-loading-file-from-CLI.patch";
+      url = "https://github.com/nh2/e57inspector/commit/a5a899ee58952ffc2971d18b3734ea405e0020f3.patch";
+      hash = "sha256-QRUv0CvX+OdH88CzI/6XjPXnAVIsf6N/Ix/qqCsSaRw=";
+    })
+  ];
+
+  postPatch = ''
+    # Fix cmake_minimum_required version compatibility with CMake >= 4.0
+    substituteInPlace app/cmake/gitversion.cmake \
+      --replace-fail "cmake_minimum_required(VERSION 3.0.0)" "cmake_minimum_required(VERSION 3.5)"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qttools
+    xercesc
+  ];
+
+  # Upstream CMakeLists.txt has no install() rules.
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 app/e57inspector -t $out/bin
+    install -Dm755 panorama/e57inspector_panorama -t $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Cross-platform E57 file viewer to list and view stored point clouds, images and metadata";
+    homepage = "https://github.com/sisakat/e57inspector";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      nh2
+      chpatrick
+    ];
+    teams = [ lib.teams.geospatial ];
+    platforms = lib.platforms.linux;
+    mainProgram = "e57inspector";
+  };
+})
