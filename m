From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: 0-unstable-2026-10-24 -> 0-unstable-2026-11-01
Date: Sun, 01 Nov 2026 13:28:48 +0000
Message-ID: <581758.patch.7cd4386b26ef@nixpkgs.nixlore.dev>
In-Reply-To: <581758@nixpkgs.nixlore.dev>
References: <581758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581758/commits/7cd4386b26efbdfc5c9b8dce6a158ceff5b6ad28
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-information-source-archive.patch    | 17 --------
 pkgs/by-name/la/ladybird/darwin-build.patch   | 41 ++++++++++---------
 pkgs/by-name/la/ladybird/package.nix          | 17 +++-----
 .../la/ladybird/webgl-generation-order.patch  | 14 -------
 4 files changed, 27 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/by-name/la/ladybird/build-information-source-archive.patch
 delete mode 100644 pkgs/by-name/la/ladybird/webgl-generation-order.patch

diff --git a/pkgs/by-name/la/ladybird/build-information-source-archive.patch b/pkgs/by-name/la/ladybird/build-information-source-archive.patch
deleted file mode 100644
index f771700dabb8..000000000000
--- a/pkgs/by-name/la/ladybird/build-information-source-archive.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-Source archives have no Git index to enumerate. Write an empty depfile in
-that case; CMake still tracks the generator and build configuration itself.
-Keep Git dependency tracking unchanged for checkouts, including worktrees.
-
---- a/Meta/Generators/generate-build-information.py
-+++ b/Meta/Generators/generate-build-information.py
-@@ -146,6 +146,10 @@
- 
- 
- def write_depfile(source, output, target):
-+    if not (source / ".git").exists():
-+        output.write_text(f"{escape_depfile_path(target)}:\n")
-+        return
-+
-     tracked_files = subprocess.check_output(["git", "-C", str(source), "ls-files", "-z"]).split(b"\0")
- 
-     dependencies = (
diff --git a/pkgs/by-name/la/ladybird/darwin-build.patch b/pkgs/by-name/la/ladybird/darwin-build.patch
index d58a424e6560..6994a4da172b 100644
--- a/pkgs/by-name/la/ladybird/darwin-build.patch
+++ b/pkgs/by-name/la/ladybird/darwin-build.patch
@@ -7,37 +7,38 @@ when no certificate file was supplied explicitly.
 
 --- a/Meta/CMake/compile_options.cmake
 +++ b/Meta/CMake/compile_options.cmake
-@@ -210,7 +210,6 @@
+@@ -232,7 +232,6 @@
  endif()
 
  if (APPLE)
 -    list(APPEND CMAKE_PREFIX_PATH /opt/homebrew)
      add_cxx_link_options(LINKER:-dead_strip)
- endif()
 
+     # The debug info of LTO code lives in the objects the linker generates, which it deletes after linking unless told
 --- a/UI/CMakeLists.txt
 +++ b/UI/CMakeLists.txt
-@@ -31,10 +31,6 @@
-         # This makes the bundle in the build directory *NOT* relocatable
+@@ -81,9 +81,6 @@
          add_custom_command(TARGET ${target_name} POST_BUILD
              COMMAND "${CMAKE_COMMAND}" -E create_symlink "${CMAKE_LIBRARY_OUTPUT_DIRECTORY}" "${bundle_dir}/Contents/lib"
--        )
--
--        add_custom_command(TARGET ${target_name} POST_BUILD
--            COMMAND codesign -s - -v -f --entitlements "${LADYBIRD_ENTITLEMENTS_FILE}" "${bundle_dir}"
          )
+-
+-        ladybird_codesign_command(codesign_command "${target_name}" "${LADYBIRD_ENTITLEMENTS_FILE}" -v "${bundle_dir}")
+-        add_custom_command(TARGET ${target_name} POST_BUILD COMMAND ${codesign_command} VERBATIM)
      endif()
 
-@@ -113,17 +109,6 @@
+     if (APPLE)
+@@ -161,19 +158,6 @@
  if (APPLE)
      set_helper_process_properties(WebDriver)
 
 -    # WebDriver and the helpers can link into the bundle after ladybird has signed it — and that leaves the seal stale
 -    # until something later relinks ladybird. Sign once more with everything in place.
 -    set(bundle_signed_stamp "${CMAKE_CURRENT_BINARY_DIR}/ladybird_bundle_signed.stamp")
+-    ladybird_codesign_command(codesign_command ladybird-bundle "${LADYBIRD_ENTITLEMENTS_FILE}" -v "$<TARGET_BUNDLE_DIR:ladybird>")
+-
 -    add_custom_command(
 -        OUTPUT "${bundle_signed_stamp}"
--        COMMAND codesign -s - -v -f --entitlements "${LADYBIRD_ENTITLEMENTS_FILE}" "$<TARGET_BUNDLE_DIR:ladybird>"
+-        COMMAND ${codesign_command}
 -        COMMAND "${CMAKE_COMMAND}" -E touch "${bundle_signed_stamp}"
 -        DEPENDS ladybird WebDriver ${ladybird_helper_processes} "${LADYBIRD_ENTITLEMENTS_FILE}"
 -        VERBATIM
@@ -48,9 +49,9 @@ when no certificate file was supplied explicitly.
  if(NOT CMAKE_SKIP_INSTALL_RULES)
 --- a/Services/RequestServer/main.cpp
 +++ b/Services/RequestServer/main.cpp
-@@ -77,6 +77,10 @@
-     if (auto result = Core::Platform::set_current_thread_qos(Core::Platform::ThreadQoS::UserInitiated); result.is_error())
-         warnln("Could not set main thread QoS: {}", result.error());
+@@ -92,6 +92,10 @@
+     if (enable_test_mode)
+         RequestServer::DNSInfo::the().loopback_domains.append("test"sv);
 
 +    // Pass the default CA bundle through the sandbox allowlist as well as to curl.
 +    if (certificates.is_empty())
@@ -61,12 +62,14 @@ when no certificate file was supplied explicitly.
          RequestServer::set_default_certificate_path(certificates.first());
 --- a/Meta/CMake/ladybird_helper_processes.cmake
 +++ b/Meta/CMake/ladybird_helper_processes.cmake
-@@ -43,7 +43,7 @@
-     file(WRITE "${entitlements_file}" "${plist}")
+@@ -54,6 +54,8 @@
+     install(FILES "${CMAKE_CURRENT_BINARY_DIR}/${target}.release.entitlements" DESTINATION entitlements
+         COMPONENT ladybird_Runtime)
 
-     add_custom_command(TARGET ${target} POST_BUILD
--        COMMAND codesign -s - -f -o runtime --entitlements "${entitlements_file}" "$<TARGET_FILE:${target}>"
+-    ladybird_codesign_command(codesign_command "${target}" "${entitlements_file}" -o runtime "$<TARGET_FILE:${target}>")
+-    add_custom_command(TARGET ${target} POST_BUILD COMMAND ${codesign_command} VERBATIM)
++    add_custom_command(TARGET ${target} POST_BUILD
 +        COMMAND rcodesign sign --code-signature-flags runtime --entitlements-xml-file "${entitlements_file}" "$<TARGET_FILE:${target}>"
-         VERBATIM
-     )
++        VERBATIM
++    )
  endfunction()
diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 8fe4cb0966b2..461c223602e7 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -65,28 +65,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2026-10-24";
+  version = "0-unstable-2026-11-01";
 
   src = fetchFromGitHub {
     owner = "LadybirdBrowser";
     repo = "ladybird";
-    rev = "7e15f8e935189b116dd178537849f2e1c94ed764";
-    hash = "sha256-xsvPE6mpbHreBvIfbmpONQywlUkE6uF6dZKzHU8M/eE=";
+    rev = "7ec8a4e31c2690dbede396ca5abee52c5050d895";
+    hash = "sha256-DMmHl2bV4aucB8BU9K3IHC/0ecF+JTyQpeqGj6aGWnw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-pPS3GJsDcvzZAEQina1v6SGPLmhtetXUX5+paTRY428=";
+    hash = "sha256-o4MoxCSyhKp8jtkyTnTgue0JvVbBqGQshb9+UvppICg=";
   };
 
-  patches = [
-    # https://github.com/LadybirdBrowser/ladybird/issues/11772
-    ./build-information-source-archive.patch
-    # https://github.com/LadybirdBrowser/ladybird/issues/12564
-    ./webgl-generation-order.patch
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # https://github.com/LadybirdBrowser/ladybird/issues/11875
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
     # https://github.com/LadybirdBrowser/ladybird/issues/11891
     ./darwin-build.patch
   ];
diff --git a/pkgs/by-name/la/ladybird/webgl-generation-order.patch b/pkgs/by-name/la/ladybird/webgl-generation-order.patch
deleted file mode 100644
index d20950e1830b..000000000000
--- a/pkgs/by-name/la/ladybird/webgl-generation-order.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-Generate GLFunctions.h before compiling LibCompositing, whose WebGL command
-headers include it. Otherwise parallel builds can compile the command sources
-before the GLFunctions generator runs.
-
---- a/Libraries/LibCompositing/CMakeLists.txt
-+++ b/Libraries/LibCompositing/CMakeLists.txt
-@@ -60,6 +60,7 @@
- test_rust_crate(MANIFEST_PATH Rust/Cargo.toml CRATE_NAME libcompositing_rust)
-
- ladybird_lib(LibCompositing compositing EXPLICIT_SYMBOL_EXPORT)
-+add_dependencies(LibCompositing generate_GLFunctions.cpp)
- target_link_libraries(LibCompositing PUBLIC LibWebCommon)
- target_link_libraries(LibCompositing PRIVATE LibCore LibGfx LibIPC LibMedia LibThreading libcompositing_rust)
-
