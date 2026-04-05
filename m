From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/34] hdf5: skip failing tests on darwin
Date: Sun, 05 Apr 2026 00:29:40 +0000
Message-ID: <506802.patch.b319aff879c3@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/b319aff879c3984e0d4efc3d9387db57a57100ba
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index 8a6da3439d2a..1897445eb7e5 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -9,6 +9,7 @@
   libaec,
   mpi,
   jdk,
+  ctestCheckHook,
   mpiCheckPhaseHook,
   enableShared ? !stdenv.hostPlatform.isStatic,
   enableStatic ? stdenv.hostPlatform.isStatic,
@@ -93,7 +94,13 @@ stdenv.mkDerivation (finalAttrs: {
   # the mpi related tests are time consuming and flaky
   doCheck = !mpiSupport;
 
-  nativeCheckInputs = lib.optional mpiSupport mpiCheckPhaseHook;
+  nativeCheckInputs = [ ctestCheckHook ] + lib.optional mpiSupport mpiCheckPhaseHook;
+
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # * On Mac OS 10.4, test/dt_arith.c has some errors in conversion from long
+    # double to (unsigned) long long and from (unsigned)long long to long double.
+    "H5TEST-dt_arith"
+  ];
 
   postInstall = ''
     find "$out" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
