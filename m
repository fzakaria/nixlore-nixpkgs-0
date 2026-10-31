From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] ladybird: 0-unstable-2026-09-18 -> 0-unstable-2026-10-06
Date: Sat, 31 Oct 2026 14:36:46 +0000
Message-ID: <581424.patch.c1db2544e047@nixpkgs.nixlore.dev>
In-Reply-To: <581424@nixpkgs.nixlore.dev>
References: <581424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581424/commits/c1db2544e047e6398f860dcf4bcf5c486f845851
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b233a793c9993418551694f6d609c219c3873038)
---
 nixos/tests/ladybird.nix                      |  4 +-
 pkgs/by-name/la/ladybird/darwin-build.patch   | 41 +++++++++++++++----
 pkgs/by-name/la/ladybird/package.nix          | 18 ++++++--
 .../la/ladybird/webgl-generation-order.patch  | 14 +++++++
 4 files changed, 63 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/la/ladybird/webgl-generation-order.patch

diff --git a/nixos/tests/ladybird.nix b/nixos/tests/ladybird.nix
index 9b7a9e51d61c..216c8f4418bc 100644
--- a/nixos/tests/ladybird.nix
+++ b/nixos/tests/ladybird.nix
@@ -23,7 +23,9 @@
     machine.succeed("echo '<!DOCTYPE html><html><body><h1>Hello world</h1></body></html>' > page.html")
     machine.execute("Ladybird file://$(pwd)/page.html >&2 &")
     machine.wait_for_window("Ladybird")
-    machine.sleep(5)
+    # On first launch, the welcome tab is selected before the requested page.
+    machine.wait_for_text("Welcome to Ladybird")
+    machine.send_key("ctrl-tab")
     machine.wait_for_text("Hello world")
     machine.screenshot("screen")
   '';
diff --git a/pkgs/by-name/la/ladybird/darwin-build.patch b/pkgs/by-name/la/ladybird/darwin-build.patch
index bafc6bdb0bf8..04fec3d81fe4 100644
--- a/pkgs/by-name/la/ladybird/darwin-build.patch
+++ b/pkgs/by-name/la/ladybird/darwin-build.patch
@@ -2,12 +2,13 @@ Link LibGfx's direct CoreText calls explicitly and use Nix dependencies
 instead of searching the host's Homebrew installation.
 
 Defer bundle signing until postFixup, after Nix has finished modifying it.
+Use rcodesign for helper and Cranelift compiler signing during the build.
 Provide a default CA bundle to both curl and the RequestServer sandbox
 when no certificate file was supplied explicitly.
 
 --- a/Libraries/LibGfx/CMakeLists.txt
 +++ b/Libraries/LibGfx/CMakeLists.txt
-@@ -97,6 +97,7 @@
+@@ -99,6 +99,7 @@
  endif()
 
  if (APPLE)
@@ -27,7 +28,7 @@ when no certificate file was supplied explicitly.
 
 --- a/UI/CMakeLists.txt
 +++ b/UI/CMakeLists.txt
-@@ -32,10 +32,6 @@
+@@ -31,10 +31,6 @@
          # This makes the bundle in the build directory *NOT* relocatable
          add_custom_command(TARGET ${target_name} POST_BUILD
              COMMAND "${CMAKE_COMMAND}" -E create_symlink "${CMAKE_LIBRARY_OUTPUT_DIRECTORY}" "${bundle_dir}/Contents/lib"
@@ -38,18 +39,18 @@ when no certificate file was supplied explicitly.
          )
      endif()
 
-@@ -111,17 +107,6 @@
+@@ -113,17 +109,6 @@
  if (APPLE)
      set_helper_process_properties(WebDriver)
 
--    # WebDriver links into the bundle after ladybird has signed it — and that leaves the seal stale until something
--    # later relinks ladybird. Sign once more with everything in place.
+-    # WebDriver and the helpers can link into the bundle after ladybird has signed it — and that leaves the seal stale
+-    # until something later relinks ladybird. Sign once more with everything in place.
 -    set(bundle_signed_stamp "${CMAKE_CURRENT_BINARY_DIR}/ladybird_bundle_signed.stamp")
 -    add_custom_command(
 -        OUTPUT "${bundle_signed_stamp}"
 -        COMMAND codesign -s - -v -f --entitlements "${LADYBIRD_ENTITLEMENTS_FILE}" "$<TARGET_BUNDLE_DIR:ladybird>"
 -        COMMAND "${CMAKE_COMMAND}" -E touch "${bundle_signed_stamp}"
--        DEPENDS ladybird WebDriver "${LADYBIRD_ENTITLEMENTS_FILE}"
+-        DEPENDS ladybird WebDriver ${ladybird_helper_processes} "${LADYBIRD_ENTITLEMENTS_FILE}"
 -        VERBATIM
 -    )
 -    add_custom_target(sign_ladybird_bundle ALL DEPENDS "${bundle_signed_stamp}")
@@ -58,9 +59,9 @@ when no certificate file was supplied explicitly.
  if(NOT CMAKE_SKIP_INSTALL_RULES)
 --- a/Services/RequestServer/main.cpp
 +++ b/Services/RequestServer/main.cpp
-@@ -69,6 +69,10 @@
-     if (wait_for_debugger)
-         Core::Process::wait_for_debugger_and_break();
+@@ -77,6 +77,10 @@
+     if (auto result = Core::Platform::set_current_thread_qos(Core::Platform::ThreadQoS::UserInitiated); result.is_error())
+         warnln("Could not set main thread QoS: {}", result.error());
 
 +    // Pass the default CA bundle through the sandbox allowlist as well as to curl.
 +    if (certificates.is_empty())
@@ -69,3 +70,25 @@ when no certificate file was supplied explicitly.
      // FIXME: Update RequestServer to support multiple custom root certificates.
      if (!certificates.is_empty())
          RequestServer::set_default_certificate_path(certificates.first());
+--- a/Meta/CMake/ladybird_helper_processes.cmake
++++ b/Meta/CMake/ladybird_helper_processes.cmake
+@@ -43,7 +43,7 @@
+     file(WRITE "${entitlements_file}" "${plist}")
+
+     add_custom_command(TARGET ${target} POST_BUILD
+-        COMMAND codesign -s - -f -o runtime --entitlements "${entitlements_file}" "$<TARGET_FILE:${target}>"
++        COMMAND rcodesign sign --code-signature-flags runtime --entitlements-xml-file "${entitlements_file}" "$<TARGET_FILE:${target}>"
+         VERBATIM
+     )
+ endfunction()
+--- a/Libraries/LibWasm/CMakeLists.txt
++++ b/Libraries/LibWasm/CMakeLists.txt
+@@ -50,7 +50,7 @@
+         set(cranelift_compiler_signed_stamp "${CMAKE_CURRENT_BINARY_DIR}/cranelift_compiler_signed.stamp")
+         add_custom_command(
+             OUTPUT "${cranelift_compiler_signed_stamp}"
+-            COMMAND codesign -s - -f -o runtime "${WASM_CRANELIFT_COMPILER_BINARY}"
++            COMMAND rcodesign sign --code-signature-flags runtime "${WASM_CRANELIFT_COMPILER_BINARY}"
+             COMMAND "${CMAKE_COMMAND}" -E touch "${cranelift_compiler_signed_stamp}"
+             DEPENDS "${WASM_CRANELIFT_COMPILER_BINARY}"
+             VERBATIM
diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index eab888b623b0..8826f7be3fd2 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -77,23 +77,25 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2026-09-18";
+  version = "0-unstable-2026-10-06";
 
   src = fetchFromGitHub {
     owner = "LadybirdBrowser";
     repo = "ladybird";
-    rev = "b90af890b56cbd51c452d929fe71abcb8adaa36f";
-    hash = "sha256-CfSC0zEn1VUZaoBHi4a91n/QLTdpapygVf9c/v44X9E=";
+    rev = "37073e789a856bcb542427cd69f3442bb22adcc8";
+    hash = "sha256-oufMcoJn09IWlDWbyjyOXw6oIKcotNkMbSyzRzTx4k8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-UshQ0YBl5TLbrEanqsNVeXgONYEux2bgBhI4ISby0Qc=";
+    hash = "sha256-EvFltK5xHWcAP67iuosI4YqngiMrX+kaocl3wutM2GU=";
   };
 
   patches = [
     # https://github.com/LadybirdBrowser/ladybird/issues/11772
     ./build-information-source-archive.patch
+    # https://github.com/LadybirdBrowser/ladybird/issues/12564
+    ./webgl-generation-order.patch
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # https://github.com/LadybirdBrowser/ladybird/issues/11875
@@ -104,6 +106,14 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     sed -i '/iconutil/d' UI/CMakeLists.txt
 
+    # Upstream suffixes its reduced FFmpeg build to coexist with system FFmpeg.
+    # Use nixpkgs' FFmpeg, which already provides the additional decoders.
+    substituteInPlace Meta/CMake/check_for_dependencies.cmake \
+      --replace-fail libavcodec-ladybird libavcodec \
+      --replace-fail libavformat-ladybird libavformat \
+      --replace-fail libavutil-ladybird libavutil \
+      --replace-fail libswresample-ladybird libswresample
+
     perl -0pi -e \
       's/find_package\(ICU 78\.[0-9]+ EXACT REQUIRED COMPONENTS data i18n uc\)/find_package(ICU ${icu78.version} EXACT REQUIRED COMPONENTS data i18n uc)/ or die "ICU dependency not found\n"' \
       Meta/CMake/check_for_dependencies.cmake
diff --git a/pkgs/by-name/la/ladybird/webgl-generation-order.patch b/pkgs/by-name/la/ladybird/webgl-generation-order.patch
new file mode 100644
index 000000000000..d23ecac413b3
--- /dev/null
+++ b/pkgs/by-name/la/ladybird/webgl-generation-order.patch
@@ -0,0 +1,14 @@
+Generate GLFunctions.h before compiling LibCompositing, whose WebGL command
+headers include it. Otherwise parallel builds can compile the command sources
+before the GLFunctions generator runs.
+
+--- a/Libraries/LibCompositing/CMakeLists.txt
++++ b/Libraries/LibCompositing/CMakeLists.txt
+@@ -67,6 +67,7 @@
+ test_rust_crate(MANIFEST_PATH Rust/Cargo.toml CRATE_NAME libcompositing_rust)
+
+ ladybird_lib(LibCompositing compositing EXPLICIT_SYMBOL_EXPORT)
++add_dependencies(LibCompositing generate_GLFunctions.cpp)
+ target_link_libraries(LibCompositing PUBLIC LibWebCommon)
+ target_link_libraries(LibCompositing PRIVATE LibCore LibGfx LibIPC LibMedia LibThreading skia libcompositing_rust)
+
