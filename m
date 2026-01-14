From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ggml: init at 0.9.5
Date: Wed, 14 Jan 2026 15:43:08 +0000
Message-ID: <480066.patch.3d694b826b22@nixpkgs.nixlore.dev>
In-Reply-To: <480066@nixpkgs.nixlore.dev>
References: <480066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480066/commits/3d694b826b2222f2ec43f53da0104ca31b1a2a58
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/ggml/package.nix | 45 ++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/gg/ggml/package.nix

diff --git a/pkgs/by-name/gg/ggml/package.nix b/pkgs/by-name/gg/ggml/package.nix
new file mode 100644
index 000000000000..f4ab7cd27c79
--- /dev/null
+++ b/pkgs/by-name/gg/ggml/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ggml";
+  version = "0.9.5";
+
+  src = fetchFromGitHub {
+    owner = "ggml-org";
+    repo = "ggml";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lNrON8vKUJU7cxfpRKsVCIWqZj3xtkaf/Fv8zNZFN6o=";
+  };
+
+  # The cmake package does not handle absolute CMAKE_INSTALL_LIBDIR and CMAKE_INSTALL_INCLUDEDIR
+  # correctly.
+  # Tracking: https://github.com/NixOS/nixpkgs/issues/144170
+  postPatch = ''
+    substituteInPlace ggml.pc.in \
+      --replace-fail \
+        "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" \
+        "@CMAKE_INSTALL_FULL_INCLUDEDIR@" \
+      --replace-fail \
+        "\''${prefix}/@CMAKE_INSTALL_LIBDIR@" \
+        "@CMAKE_INSTALL_FULL_LIBDIR@"
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "Tensor library for machine learning";
+    homepage = "https://github.com/ggml-org/ggml";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    platforms = lib.platforms.all;
+  };
+})
