From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.rocprof-compute-viewer: init at 0.1.6
Date: Wed, 08 Apr 2026 16:18:38 +0000
Message-ID: <507986.patch.b3617563339a@nixpkgs.nixlore.dev>
In-Reply-To: <507986@nixpkgs.nixlore.dev>
References: <507986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507986/commits/b3617563339a07b8c6b107598e71a30d83eaf295
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/default.nix     |  2 +
 .../rocprof-compute-viewer/default.nix        | 53 +++++++++++++++++++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/rocm-modules/rocprof-compute-viewer/default.nix

diff --git a/pkgs/development/rocm-modules/default.nix b/pkgs/development/rocm-modules/default.nix
index 01077ced8012..b850135a33ff 100644
--- a/pkgs/development/rocm-modules/default.nix
+++ b/pkgs/development/rocm-modules/default.nix
@@ -88,6 +88,8 @@ let
         inherit (llvm) clang;
       };
 
+      rocprof-compute-viewer = self.callPackage ./rocprof-compute-viewer { };
+
       rocprof-trace-decoder = self.callPackage ./rocprof-trace-decoder { };
 
       roctracer = self.callPackage ./roctracer { };
diff --git a/pkgs/development/rocm-modules/rocprof-compute-viewer/default.nix b/pkgs/development/rocm-modules/rocprof-compute-viewer/default.nix
new file mode 100644
index 000000000000..c14f0966840f
--- /dev/null
+++ b/pkgs/development/rocm-modules/rocprof-compute-viewer/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  nix-update-script,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rocprof-compute-viewer";
+  version = "0.1.6";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocprof-compute-viewer";
+    rev = finalAttrs.version;
+    hash = "sha256-hjwqU5TxV4p2EjGy5haQfQqItVtYMI7i/VIfrKZvqhE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+  ];
+
+  # tries to use qt_deploy_runtime_dependencies, but wrapQtAppsHook
+  # handles that instead
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'install(SCRIPT ''${deploy_script})' ""
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeFeature "QT_VERSION_MAJOR" "6")
+    (lib.cmakeBool "RCV_DISABLE_OPENGL" true)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Visualization tool for AMD GPU thread traces from rocprofv3 --att";
+    homepage = "https://github.com/ROCm/rocprof-compute-viewer";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "rocprof-compute-viewer";
+  };
+})
