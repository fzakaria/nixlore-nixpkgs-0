From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doctest: disable tests on `isStatic` platforms
Date: Wed, 05 Nov 2025 22:28:11 +0000
Message-ID: <458967.patch.bc905dffb221@nixpkgs.nixlore.dev>
In-Reply-To: <458967@nixpkgs.nixlore.dev>
References: <458967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458967/commits/bc905dffb221b5795f4dfe32cbf9278ba5154ddb
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `doctest` can't be built as
https://hydra.nixos.org/build/311427996:

    [ 80%] Linking CXX shared library libimplementation.so
    ld: crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
    ld: failed to set dynamic section sizes: bad value
    collect2: error: ld returned 1 exit status

Thus is fail `nixStatic` and `lixStatic` packages
in `master`. Let's disable tests that require
stared libraries.

ZHF: #457852
---
 pkgs/by-name/do/doctest/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/do/doctest/package.nix b/pkgs/by-name/do/doctest/package.nix
index 590252b0fdad..d9d8769f102b 100644
--- a/pkgs/by-name/do/doctest/package.nix
+++ b/pkgs/by-name/do/doctest/package.nix
@@ -29,6 +29,12 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isStatic [
+    # One of the examples tests shared library support
+    # and fails linking.
+    "-DDOCTEST_WITH_TESTS=OFF"
+  ];
+
   doCheck = true;
 
   # Fix the build with LLVM 21 / GCC 15.
