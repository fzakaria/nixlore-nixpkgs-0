From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blender: add test that runs Blender's own test suite
Date: Sat, 07 Nov 2026 04:29:36 +0000
Message-ID: <584269.patch.227167525a28@nixpkgs.nixlore.dev>
In-Reply-To: <584269@nixpkgs.nixlore.dev>
References: <584269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584269/commits/227167525a2812cd06f68368f05fc8ba564089be
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename existing render to test to basicRender, and it is still useful as
a quick basic check.

While this could theoretically be an `installCheck` in the main
derivation:

- I’m not yet confident in its stability or reliability
- The installCheck phase takes ~70s to run with 64 threads (and they are
  pretty well-loaded for most of that), so it would add quite a bit of
  build time. While I fixed several low-hanging-fruit failures with
  workarounds, some tests are less obvious, so I have marked them
  `WILL_FAIL`
- This makes it a lot easier to iterate on test failures, since a full
  rebuild of Blender is not necessary
- I generally think of this more as a way to do validation as-needed
  than a “this is necessary to use a build”; mainly I was getting tired
  of doing manual testing of specific functionality when something
  specific was changing, and this should cover most of those with the
  render tests

Assisted-by: Pi (Qwen3.8-27B)
---
 pkgs/by-name/bl/blender/package.nix | 116 +++++++++++++++++++++-------
 1 file changed, 87 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 5a4f706772dc..fc49913b97f8 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -90,6 +90,8 @@
   wayland-protocols,
   wayland-scanner,
   waylandSupport ? stdenv.hostPlatform.isLinux,
+  weston,
+  writableTmpDirAsHomeHook,
   zlib,
   zstd,
 }:
@@ -428,35 +430,91 @@ stdenv'.mkDerivation (finalAttrs: {
       };
 
     tests = {
-      render = runCommand "${finalAttrs.pname}-test" { nativeBuildInputs = [ mesa.llvmpipeHook ]; } ''
-        set -euo pipefail
-        cat <<'PYTHON' > scene-config.py
-        import bpy
-        bpy.context.scene.eevee.taa_render_samples = 32
-        bpy.context.scene.cycles.samples = 32
-        if ${if (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) then "True" else "False"}:
-            bpy.context.scene.cycles.use_denoising = False
-        bpy.context.scene.render.resolution_x = 100
-        bpy.context.scene.render.resolution_y = 100
-        bpy.context.scene.render.threads_mode = 'FIXED'
-        bpy.context.scene.render.threads = 1
-        PYTHON
-
-        mkdir $out
-        for engine in BLENDER_EEVEE_NEXT CYCLES; do
-          echo "Rendering with $engine..."
-          # Beware that argument order matters
-          ${lib.getExe finalAttrs.finalPackage} \
-            --background \
-            -noaudio \
-            --factory-startup \
-            --python-exit-code 1 \
-            --python scene-config.py \
-            --engine "$engine" \
-            --render-output "$out/$engine" \
-            --render-frame 1
-        done
-      '';
+      basicRender =
+        runCommand "${finalAttrs.pname}-test" { nativeBuildInputs = [ mesa.llvmpipeHook ]; }
+          ''
+            set -euo pipefail
+            cat <<'PYTHON' > scene-config.py
+            import bpy
+            bpy.context.scene.eevee.taa_render_samples = 32
+            bpy.context.scene.cycles.samples = 32
+            if ${if (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) then "True" else "False"}:
+                bpy.context.scene.cycles.use_denoising = False
+            bpy.context.scene.render.resolution_x = 100
+            bpy.context.scene.render.resolution_y = 100
+            bpy.context.scene.render.threads_mode = 'FIXED'
+            bpy.context.scene.render.threads = 1
+            PYTHON
+
+            mkdir $out
+            for engine in BLENDER_EEVEE_NEXT CYCLES; do
+              echo "Rendering with $engine..."
+              # Beware that argument order matters
+              ${lib.getExe finalAttrs.finalPackage} \
+                --background \
+                -noaudio \
+                --factory-startup \
+                --python-exit-code 1 \
+                --python scene-config.py \
+                --engine "$engine" \
+                --render-output "$out/$engine" \
+                --render-frame 1
+            done
+          '';
+
+      blenderTests = blender.overrideAttrs (old: {
+        pname = "blender-tests";
+
+        nativeBuildInputs = old.nativeBuildInputs ++ [
+          python3Packages.docutils
+        ];
+
+        cmakeFlags = old.cmakeFlags ++ [
+          (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${lib.getBin blender}/bin") # Test against already-built blender
+          (lib.cmakeBool "WITH_INSTALL_PORTABLE" true)
+        ];
+
+        postPatch =
+          old.postPatch
+          # alembic_root is the dev output, but this needs the exe
+          + ''
+            substituteInPlace tests/python/alembic_export_tests.py \
+              --replace-fail \
+                'cls.alembic_root = pathlib.Path(args.alembic_root)' \
+                'cls.alembic_root = pathlib.Path("${alembic}")'
+          ''
+          # disable failing tests (but make them complain if they start passing)
+          + ''
+            cat <<'EOF' >> tests/python/CMakeLists.txt
+              set_tests_properties(cycles_pointcloud_cpu PROPERTIES WILL_FAIL TRUE)
+              set_tests_properties(geo_node_mesh_uv_unwrap PROPERTIES WILL_FAIL TRUE)
+              set_tests_properties(imbuf_save PROPERTIES WILL_FAIL TRUE)
+              set_tests_properties(io_usd_export PROPERTIES WILL_FAIL TRUE)
+              set_tests_properties(script_bundled_modules PROPERTIES WILL_FAIL TRUE)
+            EOF
+          '';
+
+        dontBuild = true;
+        installPhase = ''
+          runHook preInstall
+          touch $out
+          runHook postInstall
+        '';
+        postInstall = "";
+        dontFixup = true;
+
+        doInstallCheck = true;
+        nativeInstallCheckInputs = [
+          weston
+          writableTmpDirAsHomeHook
+        ];
+        installCheckPhase = ''
+          runHook preInstallCheck
+          TBB_ENABLE_SANITIZERS=1 ctest --test-dir . --output-on-failure
+          runHook postInstallCheck
+        '';
+      });
+
       tester-cudaAvailable = cudaPackages.writeGpuTestPython { } ''
         import subprocess
         subprocess.run([${
