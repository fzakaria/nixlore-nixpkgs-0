From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjfx: fix build with withWebKit = true using CMake >= 4.4.0
Date: Sat, 19 Sep 2026 09:37:00 +0000
Message-ID: <564856.patch.f126aaf3f4dd@nixpkgs.nixlore.dev>
In-Reply-To: <564856@nixpkgs.nixlore.dev>
References: <564856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564856/commits/f126aaf3f4dd6e1d6ce1fa05be22b4e360aa42b7
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #564622
---
 pkgs/by-name/op/openjfx/package.nix | 85 +++++++++++++++++------------
 1 file changed, 49 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index 5194abbd0eaf..ac82d293d33c 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -64,42 +64,55 @@ stdenv.mkDerivation {
 
   inherit (source) src;
 
-  patches = lib.optionals (!atLeast23) (
-    if atLeast21 then
-      [
-        ./21/patches/backport-ffmpeg-7-support-jfx21.patch
-      ]
-    else
-      [
-        ./17/patches/backport-ffmpeg-6-support-jfx11.patch
-        ./17/patches/backport-ffmpeg-7-support-jfx11.patch
-
-        # Build with Gradle 8
-        (fetchpatch2 {
-          # Yes, this patch taken from the jfx21u repo is intended to be
-          # applied to jfx17.
-          url = "https://github.com/openjdk/jfx21u/commit/7f704c24c2238f9d7bb744a20667a8c1337decc6.patch?full_index=1";
-          excludes = [
-            # The patch fails to apply to these files, but with the exception
-            # of build.properties (which is patched in postPatch), none of them
-            # matter.
-            "build.properties"
-            "gradle/legal/gradle.md"
-            "gradle/wrapper/gradle-wrapper.properties"
-            "gradlew"
-          ];
-          hash = "sha256-WuJtzPy0IV4xvn+i5xeDqekWO0VR2GIfsYKkEmh8KKU=";
-        })
-        # Drop GTK2 support
-        (fetchpatch2 {
-          url = "https://github.com/openjdk/jfx/commit/63635ee8160ba6507d625c44320b58e2f9bfb87a.patch?full_index=1";
-          includes = [
-            "buildSrc/linux.gradle"
-          ];
-          hash = "sha256-p2vRy8jA/JJBGCC5irV3gGbcJqChFNi+ViMeQ1wjtU0=";
-        })
-      ]
-  );
+  patches =
+    lib.optionals (!atLeast23) (
+      if atLeast21 then
+        [
+          ./21/patches/backport-ffmpeg-7-support-jfx21.patch
+        ]
+      else
+        [
+          ./17/patches/backport-ffmpeg-6-support-jfx11.patch
+          ./17/patches/backport-ffmpeg-7-support-jfx11.patch
+
+          # Build with Gradle 8
+          (fetchpatch2 {
+            # Yes, this patch taken from the jfx21u repo is intended to be
+            # applied to jfx17.
+            url = "https://github.com/openjdk/jfx21u/commit/7f704c24c2238f9d7bb744a20667a8c1337decc6.patch?full_index=1";
+            excludes = [
+              # The patch fails to apply to these files, but with the exception
+              # of build.properties (which is patched in postPatch), none of them
+              # matter.
+              "build.properties"
+              "gradle/legal/gradle.md"
+              "gradle/wrapper/gradle-wrapper.properties"
+              "gradlew"
+            ];
+            hash = "sha256-WuJtzPy0IV4xvn+i5xeDqekWO0VR2GIfsYKkEmh8KKU=";
+          })
+          # Drop GTK2 support
+          (fetchpatch2 {
+            url = "https://github.com/openjdk/jfx/commit/63635ee8160ba6507d625c44320b58e2f9bfb87a.patch?full_index=1";
+            includes = [
+              "buildSrc/linux.gradle"
+            ];
+            hash = "sha256-p2vRy8jA/JJBGCC5irV3gGbcJqChFNi+ViMeQ1wjtU0=";
+          })
+        ]
+    )
+    ++ lib.optionals withWebKit [
+      # Building WebKit using CMake >= 4.4.0 requires patching a malformed CMake expression.
+      # https://bugs.webkit.org/show_bug.cgi?id=319196
+      # https://gitlab.kitware.com/cmake/cmake/-/work_items/26424
+      (fetchpatch2 {
+        name = "cmake4.4-linked-into-quoting.patch";
+        url = "https://aur.archlinux.org/cgit/aur.git/plain/cmake4-linked-into-quoting.patch?h=webkit2gtk&id=bcf95cb5382e16354be70b0a3c88436917588c8a";
+        stripLen = 1;
+        extraPrefix = "modules/javafx.web/src/main/native/";
+        hash = "sha256-W/sYyzrE12kEA993bfru6igiBdkyRtMiKBRjJqXN97g=";
+      })
+    ];
 
   nativeBuildInputs = [
     gradle_8
