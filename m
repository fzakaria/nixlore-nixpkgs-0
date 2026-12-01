From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ompl: init at 2.0.2
Date: Tue, 01 Dec 2026 06:43:27 +0000
Message-ID: <595972.patch.3b14f684019b@nixpkgs.nixlore.dev>
In-Reply-To: <595972@nixpkgs.nixlore.dev>
References: <595972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595972/commits/3b14f684019bbe165178c62af50977095027ab11
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 pkgs/by-name/om/ompl/package.nix | 64 ++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/om/ompl/package.nix

diff --git a/pkgs/by-name/om/ompl/package.nix b/pkgs/by-name/om/ompl/package.nix
new file mode 100644
index 000000000000..8285aa86aa63
--- /dev/null
+++ b/pkgs/by-name/om/ompl/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  cmake,
+  doxygen,
+
+  # buildInputs
+  boost,
+  eigen_5,
+  flann,
+  yaml-cpp,
+
+  # passthru
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ompl";
+  version = "2.0.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ompl";
+    repo = "ompl";
+    tag = finalAttrs.version;
+    hash = "sha256-tG+XXbAlehdOTgRM5prlL+9TJlkav2YMEXLQ0ZSbzjo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+  ];
+
+  buildInputs = [
+    boost
+    flann
+    yaml-cpp
+  ];
+
+  propagatedBuildInputs = [
+    eigen_5
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "OMPL_BUILD_DEMOS" false)
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Library of sampling-based motion algorithms for robotics";
+    homepage = "https://github.com/ompl/ompl";
+    changelog = "https://github.com/ompl/ompl/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.evanwporter ];
+    platforms = lib.platforms.all;
+  };
+})
