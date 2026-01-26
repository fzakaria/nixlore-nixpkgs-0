From: "Dusty Pomerleau" <dustypomerleau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rimage: init at 0.12.3
Date: Mon, 26 Jan 2026 09:43:12 +0000
Message-ID: <483922.patch.fb18cba307cf@nixpkgs.nixlore.dev>
In-Reply-To: <483922@nixpkgs.nixlore.dev>
References: <483922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483922/commits/fb18cba307cf986ea7dbb58d42162b780d9b26c0
X-GitHub-Login: dustypomerleau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-0.17.2+libaom.3.11.0-cmake-nasm-fix.patch | 21 ++++++
 pkgs/by-name/ri/rimage/package.nix            | 66 +++++++++++++++++++
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/ri/rimage/libaom-sys-0.17.2+libaom.3.11.0-cmake-nasm-fix.patch
 create mode 100644 pkgs/by-name/ri/rimage/package.nix

diff --git a/pkgs/by-name/ri/rimage/libaom-sys-0.17.2+libaom.3.11.0-cmake-nasm-fix.patch b/pkgs/by-name/ri/rimage/libaom-sys-0.17.2+libaom.3.11.0-cmake-nasm-fix.patch
new file mode 100644
index 000000000000..744d0a05da55
--- /dev/null
+++ b/pkgs/by-name/ri/rimage/libaom-sys-0.17.2+libaom.3.11.0-cmake-nasm-fix.patch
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
diff --git a/pkgs/by-name/ri/rimage/package.nix b/pkgs/by-name/ri/rimage/package.nix
new file mode 100644
index 000000000000..45939e1b3ffd
--- /dev/null
+++ b/pkgs/by-name/ri/rimage/package.nix
@@ -0,0 +1,66 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  nasm,
+  perl,
+  qemu,
+  rustPlatform,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rimage";
+  version = "0.12.3";
+
+  src = fetchFromGitHub {
+    owner = "SalOne22";
+    repo = "rimage";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I7nOvxRORdZeolBABt5u94Ij0PI/AiLi4wbN+C02haQ=";
+  };
+
+  auditable = false;
+
+  cargoHash = "sha256-kfOzzVkxHDqVrhX6vZF18f9hAXK9SKwezJphH0QGE4E=";
+
+  nativeBuildInputs = [
+    cmake
+    nasm
+    perl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    qemu
+  ];
+
+  cargoBuildFlags = [ "--bin=rimage" ];
+
+  buildFeatures = [
+    "build-binary"
+    "icc"
+  ];
+
+  patches = [
+    # The below patch is needed to fix this build, until the upstream dependency (libavif-rs) fixes the problem.
+    # The explicit `patchFlags` can also be removed when this patch becomes obsolete.
+    # <https://github.com/njaard/libavif-rs/issues/122>
+    ./libaom-sys-0.17.2+libaom.3.11.0-cmake-nasm-fix.patch
+  ];
+
+  patchFlags = [
+    "-p1"
+    "--directory=../rimage-${finalAttrs.version}-vendor"
+  ];
+
+  meta = {
+    description = "Rust image optimization CLI tool inspired by squoosh";
+    homepage = "https://github.com/SalOne22/rimage";
+    changelog = "https://github.com/SalOne22/rimage/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ dustypomerleau ];
+    mainProgram = "rimage";
+  };
+})
