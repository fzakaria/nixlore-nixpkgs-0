From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eigen_5: init at 5.0.1
Date: Sun, 28 Sep 2025 09:45:09 +0000
Message-ID: <446866.patch.d3d4f91ff10f@nixpkgs.nixlore.dev>
In-Reply-To: <446866@nixpkgs.nixlore.dev>
References: <446866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446866/commits/d3d4f91ff10f683bf0d2cf674edbf3acb9942898
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: qbisicwate <qbisicwate@gmail.com>
---
 pkgs/by-name/ei/eigen_5/package.nix | 67 +++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ei/eigen_5/package.nix

diff --git a/pkgs/by-name/ei/eigen_5/package.nix b/pkgs/by-name/ei/eigen_5/package.nix
new file mode 100644
index 000000000000..4f2f8f6135ce
--- /dev/null
+++ b/pkgs/by-name/ei/eigen_5/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+
+  stdenv,
+  fetchFromGitLab,
+  fetchpatch,
+  nix-update-script,
+
+  # nativeBuildInputs
+  doxygen,
+  cmake,
+  graphviz,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "eigen";
+  version = "5.0.1";
+
+  src = fetchFromGitLab {
+    owner = "libeigen";
+    repo = "eigen";
+    tag = finalAttrs.version;
+    hash = "sha256-8TW1MUXt2gWJmu5YbUWhdvzNBiJ/KIVwIRf2XuVZeqo=";
+  };
+
+  patches = [
+    # merged upstream
+    (fetchpatch {
+      name = "fix-doc.patch";
+      url = "https://gitlab.com/libeigen/eigen/-/commit/976f15ebca3f486902c3da4c98b8f92c3c4ed7a4.diff";
+      hash = "sha256-/FSXhY+/ZRKfE/aIDAgP+DoNCtH8ikUItYGmfo+QH0E=";
+    })
+  ];
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  nativeBuildInputs = [
+    doxygen
+    cmake
+    graphviz
+  ];
+
+  postInstall = ''
+    cmake --build . -t install-doc
+  '';
+
+  # tests are super long and mostly flaky
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://eigen.tuxfamily.org";
+    description = "C++ template library for linear algebra: vectors, matrices, and related algorithms";
+    changelog = "https://gitlab.com/libeigen/eigen/-/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [
+      nim65s
+      pbsds
+      raskin
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
