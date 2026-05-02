From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] python3Packages.comfy-aimdo: init at 0.4.10
Date: Sat, 02 May 2026 04:52:57 +0000
Message-ID: <515744.patch.a749274af00e@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744/commits/a749274af00e5ce07df6490ea745a2683fe01857
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/comfy-aimdo/default.nix    | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfy-aimdo/default.nix

diff --git a/pkgs/development/python-modules/comfy-aimdo/default.nix b/pkgs/development/python-modules/comfy-aimdo/default.nix
new file mode 100644
index 000000000000..5c4bdcdb8a02
--- /dev/null
+++ b/pkgs/development/python-modules/comfy-aimdo/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  capstone,
+  cmake,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  comfyui,
+}:
+
+let
+  funchookVersion = "1.1.3";
+  funchook = fetchFromGitHub {
+    owner = "kubo";
+    repo = "funchook";
+    tag = "v${funchookVersion}";
+    fetchSubmodules = true;
+    hash = "sha256-u/RXMNyKL6L7p5gEFnAQTErPXXGKXv74jbYlBbG0Wy4=";
+  };
+in
+buildPythonPackage (finalAttrs: {
+  pname = "comfy-aimdo";
+  version = "0.4.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Comfy-Org";
+    repo = "comfy-aimdo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-57z8NrEabc0RrTJavbdbpOZSLkNarPA2D+hZ+WUS4r4=";
+  };
+
+  postPatch = ''
+    chmod +x scripts/*.sh
+    patchShebangs scripts/*.sh
+
+    substituteInPlace scripts/build-linux-aimdo.sh \
+      --replace-fail '-j"$(getconf _NPROCESSORS_ONLN 2>/dev/null || echo 1)"' '-j$NIX_BUILD_CORES'
+
+    mkdir build
+    cp -r ${funchook} build/funchook-${funchookVersion}
+
+    mkdir -p build/funchook-${funchookVersion}-capstone
+    cp -r ${capstone.src} build/funchook-${funchookVersion}-capstone/capstone-src
+
+    chmod -R +w build
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  preBuild = ''
+    ./scripts/build-linux-aimdo.sh
+  '';
+
+  # Upstream ships no test suite at this tag.
+  doCheck = false;
+
+  pythonImportsCheck = [ "comfy_aimdo" ];
+
+  meta = {
+    description = "AI model dynamic offloader for ComfyUI";
+    homepage = "https://github.com/Comfy-Org/comfy-aimdo";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    inherit (comfyui.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d3aa4d4a27d0..381e1c128b0f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3457,6 +3457,8 @@ self: super: with self; {
 
   cometx = callPackage ../development/python-modules/cometx { };
 
+  comfy-aimdo = callPackage ../development/python-modules/comfy-aimdo { };
+
   comicapi = callPackage ../development/python-modules/comicapi { };
 
   comicon = callPackage ../development/python-modules/comicon { };
