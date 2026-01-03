From: "clakoclast" <236717793+clakoclast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oculante: Fix build failure due to transitive dependency `libaom-sys` build failure
Date: Sat, 03 Jan 2026 12:03:38 +0000
Message-ID: <476565.patch.8bf6e0e4eb15@nixpkgs.nixlore.dev>
In-Reply-To: <476565@nixpkgs.nixlore.dev>
References: <476565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476565/commits/8bf6e0e4eb151afd0c31976e4ad0c105b1e60ead
X-GitHub-Login: clakoclast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit should be reverted when https://github.com/njaard/libavif-rs/issues/122 is resolved.
---
 ...-0.17.2+libaom.3.11.0-cmake-nasm-fix.patch | 21 +++++++++++++++++++
 pkgs/by-name/oc/oculante/package.nix          | 12 +++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/oc/oculante/libaom-sys-0.17.2+libaom.3.11.0-cmake-nasm-fix.patch

diff --git a/pkgs/by-name/oc/oculante/libaom-sys-0.17.2+libaom.3.11.0-cmake-nasm-fix.patch b/pkgs/by-name/oc/oculante/libaom-sys-0.17.2+libaom.3.11.0-cmake-nasm-fix.patch
new file mode 100644
index 000000000000..744d0a05da55
--- /dev/null
+++ b/pkgs/by-name/oc/oculante/libaom-sys-0.17.2+libaom.3.11.0-cmake-nasm-fix.patch
@@ -0,0 +1,21 @@
+--- a/libaom-sys-0.17.2+libaom.3.11.0/vendor/build/cmake/aom_optimization.cmake
++++ b/libaom-sys-0.17.2+libaom.3.11.0/vendor/build/cmake/aom_optimization.cmake
+@@ -212,7 +212,7 @@ endfunction()
+ # Currently checks only for presence of required object formats and support for
+ # the -Ox argument (multipass optimization).
+ function(test_nasm)
+-  execute_process(COMMAND ${CMAKE_ASM_NASM_COMPILER} -hf
++  execute_process(COMMAND ${CMAKE_ASM_NASM_COMPILER} -hO
+                   OUTPUT_VARIABLE nasm_helptext)
+ 
+   if(NOT "${nasm_helptext}" MATCHES "-Ox")
+@@ -220,6 +220,9 @@ function(test_nasm)
+       FATAL_ERROR "Unsupported nasm: multipass optimization not supported.")
+   endif()
+ 
++  execute_process(COMMAND ${CMAKE_ASM_NASM_COMPILER} -hf
++                  OUTPUT_VARIABLE nasm_helptext)
++
+   if("${AOM_TARGET_CPU}" STREQUAL "x86")
+     if("${AOM_TARGET_SYSTEM}" STREQUAL "Darwin")
+       if(NOT "${nasm_helptext}" MATCHES "macho32")
diff --git a/pkgs/by-name/oc/oculante/package.nix b/pkgs/by-name/oc/oculante/package.nix
index 72976e469153..747f389c98f7 100644
--- a/pkgs/by-name/oc/oculante/package.nix
+++ b/pkgs/by-name/oc/oculante/package.nix
@@ -67,6 +67,18 @@ rustPlatform.buildRustPackage rec {
     "--skip=thumbnails::test_thumbs" # broken as of v0.9.2
   ];
 
+  patches = [
+    # The below patch is needed to fix this build, until the upstream dependency (libavif-rs) fixes the problem.
+    # The explicit `patchFlags` can also be removed when this patch becomes obsolete.
+    # <https://github.com/njaard/libavif-rs/issues/122>
+    ./libaom-sys-0.17.2+libaom.3.11.0-cmake-nasm-fix.patch
+  ];
+
+  patchFlags = [
+    "-p1"
+    "--directory=../${pname}-${version}-vendor"
+  ];
+
   postInstall = ''
     install -Dm444 $src/res/icons/icon.png $out/share/icons/hicolor/128x128/apps/oculante.png
     install -Dm444 $src/res/oculante.desktop -t $out/share/applications
