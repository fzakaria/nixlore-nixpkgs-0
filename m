From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] obs-studio: formatting
Date: Tue, 10 Mar 2026 23:14:01 +0000
Message-ID: <498663.patch.3c5f03c864d3@nixpkgs.nixlore.dev>
In-Reply-To: <498663@nixpkgs.nixlore.dev>
References: <498663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498663/commits/3c5f03c864d3a5fe3720a93cad329ccd404c320c
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/darwin.nix | 52 +++++++++----------
 1 file changed, 26 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/darwin.nix b/pkgs/applications/video/obs-studio/darwin.nix
index 29dd18355c38..254964df03ee 100644
--- a/pkgs/applications/video/obs-studio/darwin.nix
+++ b/pkgs/applications/video/obs-studio/darwin.nix
@@ -61,32 +61,32 @@ in
   ];
 
   postPatch = ''
-                substituteInPlace cmake/macos/defaults.cmake \
-                  --replace-fail 'include(buildspec)' ""
-
-                # The upstream release pipeline uses the Xcode generator; nixpkgs uses Ninja
-                # so the build can run in the sandbox without depending on xcodebuild.
-                substituteInPlace cmake/macos/compilerconfig.cmake \
-                  --replace-fail 'if(NOT XCODE)' 'if(FALSE)' \
-                  --replace-fail 'check_sdk_requirements()' ""
-
-                substituteInPlace CMakeLists.txt \
-                  --replace-fail 'project(obs-studio VERSION ''${OBS_VERSION_CANONICAL})' \
-                             'project(obs-studio VERSION ''${OBS_VERSION_CANONICAL} LANGUAGES C CXX OBJC OBJCXX Swift)'
-
-                substituteInPlace cmake/macos/helpers.cmake \
-                  --replace-fail '        COMMAND /bin/ln -fs obs-frontend-api.dylib libobs-frontend-api.1.dylib' '        COMMAND "''${CMAKE_COMMAND}" -E true' \
-                  --replace-fail '        WORKING_DIRECTORY "$<TARGET_BUNDLE_CONTENT_DIR:''${target}>/Frameworks"' "" \
-                  --replace-fail '        COMMENT "Create symlink for legacy obs-frontend-api"' '        COMMENT "Skip legacy obs-frontend-api symlink for nixpkgs"'
-
-                # OBS enables SWIG's Python stable ABI on Windows and macOS, but we only
-                # need the Windows path here; deleting the argument entirely breaks CMake.
-                substituteInPlace shared/obs-scripting/obspython/CMakeLists.txt \
-                  --replace-fail '$<$<PLATFORM_ID:Windows,Darwin>:-py3-stable-abi>' '$<$<PLATFORM_ID:Windows>:-py3-stable-abi>'
-                substituteInPlace shared/obs-scripting/cmake/python.cmake \
-                  --replace-fail '$<$<PLATFORM_ID:Windows,Darwin>:-py3-stable-abi>' '$<$<PLATFORM_ID:Windows>:-py3-stable-abi>' \
-                  --replace-fail 'target_link_libraries(obs-scripting PRIVATE $<$<PLATFORM_ID:Linux,FreeBSD,OpenBSD>:Python::Python>)' 'target_link_libraries(obs-scripting PRIVATE $<$<PLATFORM_ID:Linux,FreeBSD,OpenBSD,Darwin>:Python::Python>)' \
-                  --replace-fail 'target_link_options(obs-scripting PRIVATE $<$<PLATFORM_ID:Darwin>:LINKER:-undefined,dynamic_lookup>)' ""
+    substituteInPlace cmake/macos/defaults.cmake \
+      --replace-fail 'include(buildspec)' ""
+
+    # The upstream release pipeline uses the Xcode generator; nixpkgs uses Ninja
+    # so the build can run in the sandbox without depending on xcodebuild.
+    substituteInPlace cmake/macos/compilerconfig.cmake \
+      --replace-fail 'if(NOT XCODE)' 'if(FALSE)' \
+      --replace-fail 'check_sdk_requirements()' ""
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'project(obs-studio VERSION ''${OBS_VERSION_CANONICAL})' \
+                 'project(obs-studio VERSION ''${OBS_VERSION_CANONICAL} LANGUAGES C CXX OBJC OBJCXX Swift)'
+
+    substituteInPlace cmake/macos/helpers.cmake \
+      --replace-fail '        COMMAND /bin/ln -fs obs-frontend-api.dylib libobs-frontend-api.1.dylib' '        COMMAND "''${CMAKE_COMMAND}" -E true' \
+      --replace-fail '        WORKING_DIRECTORY "$<TARGET_BUNDLE_CONTENT_DIR:''${target}>/Frameworks"' "" \
+      --replace-fail '        COMMENT "Create symlink for legacy obs-frontend-api"' '        COMMENT "Skip legacy obs-frontend-api symlink for nixpkgs"'
+
+    # OBS enables SWIG's Python stable ABI on Windows and macOS, but we only
+    # need the Windows path here; deleting the argument entirely breaks CMake.
+    substituteInPlace shared/obs-scripting/obspython/CMakeLists.txt \
+      --replace-fail '$<$<PLATFORM_ID:Windows,Darwin>:-py3-stable-abi>' '$<$<PLATFORM_ID:Windows>:-py3-stable-abi>'
+    substituteInPlace shared/obs-scripting/cmake/python.cmake \
+      --replace-fail '$<$<PLATFORM_ID:Windows,Darwin>:-py3-stable-abi>' '$<$<PLATFORM_ID:Windows>:-py3-stable-abi>' \
+      --replace-fail 'target_link_libraries(obs-scripting PRIVATE $<$<PLATFORM_ID:Linux,FreeBSD,OpenBSD>:Python::Python>)' 'target_link_libraries(obs-scripting PRIVATE $<$<PLATFORM_ID:Linux,FreeBSD,OpenBSD,Darwin>:Python::Python>)' \
+      --replace-fail 'target_link_options(obs-scripting PRIVATE $<$<PLATFORM_ID:Darwin>:LINKER:-undefined,dynamic_lookup>)' ""
   '';
 
   # curl 8's header-side typechecker rejects several legacy OBS call sites.
