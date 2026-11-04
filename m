From: "Graham J. Norris" <oss@grahamjnorris.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] gslib: init at 1.0.9
Date: Wed, 04 Nov 2026 06:12:03 +0000
Message-ID: <583012.patch.d75610322a43@nixpkgs.nixlore.dev>
In-Reply-To: <583012@nixpkgs.nixlore.dev>
References: <583012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583012/commits/d75610322a43d5c26fc0c8ffb551e697d5edbffa
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[gslib](https://github.com/Nek5000/gslib) is a C library for sparse
communications (gather/scatter).

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gs/gslib/package.nix | 74 +++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/gs/gslib/package.nix

diff --git a/pkgs/by-name/gs/gslib/package.nix b/pkgs/by-name/gs/gslib/package.nix
new file mode 100644
index 000000000000..e430baf4a02c
--- /dev/null
+++ b/pkgs/by-name/gs/gslib/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fixDarwinDylibNames,
+  mpi,
+  mpiSupport ? true,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gslib";
+  version = "1.0.9";
+
+  src = fetchFromGitHub {
+    owner = "Nek5000";
+    repo = "gslib";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cQYCuw1wszcbVv7WXMl8fKssab1ZytsYia6u13o5kts=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
+
+  # gslib.h includes mpi.h when built with MPI
+  propagatedBuildInputs = lib.optional mpiSupport mpi;
+
+  makeFlags = [
+    "CC=${if mpiSupport then "${lib.getDev mpi}/bin/mpicc" else "${stdenv.cc.targetPrefix}cc"}"
+    "MPI=${if mpiSupport then "1" else "0"}"
+    "BLAS=0"
+    "CFLAGS=-O2"
+    "LDFLAGS=-lm"
+    "INSTALL_ROOT=${placeholder "out"}"
+  ]
+  ++ (
+    if stdenv.hostPlatform.isStatic then
+      [
+        "STATIC=1"
+        "SHARED=0"
+      ]
+    else
+      [
+        "STATIC=0"
+        "SHARED=1"
+      ]
+  );
+
+  enableParallelBuilding = true;
+
+  # The default target also installs; only build the library here.
+  buildFlags = [ "lib" ];
+
+  passthru = {
+    inherit mpiSupport;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Scalable parallel gather/scatter and point-location library";
+    longDescription = ''
+      gslib is a lightweight C library from Nek5000 providing scalable
+      gather/scatter communication kernels (gs), the crystal router, and
+      robust parallel point location and interpolation for high-order
+      spectral element meshes (findpts).
+    '';
+    homepage = "https://github.com/Nek5000/gslib";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ grahamnorris ];
+    platforms = lib.platforms.unix;
+  };
+})
