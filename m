From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openjpeg: fix OPENJPEG_INSTALL_PACKAGE_DIR cmake variable
Date: Sun, 27 Jul 2025 21:43:12 +0000
Message-ID: <428932.patch.0d5bec93040f@nixpkgs.nixlore.dev>
In-Reply-To: <428932@nixpkgs.nixlore.dev>
References: <428932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428932/commits/0d5bec93040f2c628e1e71aba4882da0413599a1
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjpeg/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/op/openjpeg/package.nix b/pkgs/by-name/op/openjpeg/package.nix
index 73c52fc03ce3..00feceed9031 100644
--- a/pkgs/by-name/op/openjpeg/package.nix
+++ b/pkgs/by-name/op/openjpeg/package.nix
@@ -44,6 +44,14 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  postPatch = lib.optionalString (lib.elem "dev" finalAttrs.outputs) ''
+    # Fix OPENJPEG_INSTALL_PACKAGE_DIR, the directory to install OpenJPEG cmake modules.
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        ${lib.escapeShellArg ''set(OPENJPEG_INSTALL_PACKAGE_DIR "''${CMAKE_INSTALL_LIBDIR}/cmake/''${OPENJPEG_INSTALL_SUBDIR}")''} \
+        ${lib.escapeShellArg ''set(OPENJPEG_INSTALL_PACKAGE_DIR "${placeholder "dev"}/lib/cmake/''${OPENJPEG_INSTALL_SUBDIR}")''}
+  '';
+
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
     "-DBUILD_CODEC=ON"
