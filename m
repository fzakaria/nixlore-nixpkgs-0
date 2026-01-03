From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] mbedtls: enable winpthreads on MinGW
Date: Sat, 03 Jan 2026 16:07:40 +0000
Message-ID: <476638.patch.edda44585867@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638/commits/edda4458586772bef8f8d608941b75ee7213f091
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mbedtls installs headers that include <pthread.h> when threading is enabled.

On MinGW, provide winpthreads (windows.pthreads), link with -lpthread, and use the upstream CMake knobs to link pthreads and avoid fatal warnings.

Also gate tests so they only run when the build platform can execute the host platform.

Reference: MSYS2 mingw-w64-mbedtls packaging.
---
 pkgs/development/libraries/mbedtls/generic.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mbedtls/generic.nix b/pkgs/development/libraries/mbedtls/generic.nix
index df19340cf0d8..cb58799fd97d 100644
--- a/pkgs/development/libraries/mbedtls/generic.nix
+++ b/pkgs/development/libraries/mbedtls/generic.nix
@@ -10,6 +10,7 @@
   ninja,
   perl, # Project uses Perl for scripting and testing
   python3,
+  windows,
 
   enableThreading ? true, # Threading can be disabled to increase security https://tls.mbed.org/kb/development/thread-safety-and-multi-threading
 }:
@@ -36,6 +37,14 @@ stdenv.mkDerivation rec {
     python3
   ];
 
+  # MSYS2 builds mbedtls for MinGW with winpthreads and pthread linkage enabled.
+  #
+  # mbedtls installs headers that include <pthread.h> when pthread threading is
+  # enabled, so downstream consumers must see the pthread headers too.
+  buildInputs = lib.optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
+  propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isMinGW "-lpthread";
+
   strictDeps = true;
 
   # trivialautovarinit on clang causes test failures
@@ -54,9 +63,15 @@ stdenv.mkDerivation rec {
     # the repository and do not need to be regenerated. See:
     # https://github.com/Mbed-TLS/mbedtls/releases/tag/v3.3.0 below "Requirement changes".
     "-DGEN_FILES=off"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    # MSYS2 disables fatal warnings (mbedtls builds with -Werror by default).
+    "-DMBEDTLS_FATAL_WARNINGS=OFF"
+    # Match MSYS2: link against winpthreads.
+    "-DLINK_WITH_PTHREAD=ON"
   ];
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   # Parallel checking causes test failures
   # https://github.com/Mbed-TLS/mbedtls/issues/4980
