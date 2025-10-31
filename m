From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] bazel_7: make bazelDeps deterministic on darwin
Date: Fri, 31 Oct 2025 18:53:31 +0000
Message-ID: <457326.patch.b6c32933e0aa@nixpkgs.nixlore.dev>
In-Reply-To: <457326@nixpkgs.nixlore.dev>
References: <457326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457326/commits/b6c32933e0aa03528a675dea9e3980d6da0ca9ae
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rules_jvm_external vendors imported_maven_install.json as an absolute
symlink into the build directory. On Linux that is always /build, but
on Darwin the build directory has a random name per build, so the
bazelDeps FOD hash differed on every build.

Pin the link to the Linux path in bazelDeps, and re-point it at the
actual source tree in the main build (a no-op on Linux, a fix for the
previously dangling link on Darwin).

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ba/bazel_7/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ba/bazel_7/package.nix b/pkgs/by-name/ba/bazel_7/package.nix
index e2ad6ac85830..bf956712f198 100644
--- a/pkgs/by-name/ba/bazel_7/package.nix
+++ b/pkgs/by-name/ba/bazel_7/package.nix
@@ -243,6 +243,13 @@ let
         # see https://bazel.build/external/vendor#vendor-symlinks for more details
         rm vendor_dir/bazel-external
 
+        # rules_jvm_external records an absolute symlink into the build
+        # directory. That is always /build on Linux, but on Darwin it has a
+        # random name per build, making the output non-deterministic. Pin it
+        # to the Linux path; the main build re-points it at its own source.
+        ln -sfn /build/bazel_src/maven_install.json \
+          vendor_dir/rules_jvm_external~~maven~maven/imported_maven_install.json
+
         runHook postBuild
       '';
 
@@ -591,6 +598,9 @@ stdenv.mkDerivation rec {
     # Augment bundled repository_cache with our extra paths
     mkdir vendor_dir
     ${lndir}/bin/lndir ${bazelDeps}/vendor_dir vendor_dir
+    # See the matching comment in bazelDeps
+    ln -sfn "$PWD/bazel_src/maven_install.json" \
+      vendor_dir/rules_jvm_external~~maven~maven/imported_maven_install.json
     rm vendor_dir/VENDOR.bazel
     find vendor_dir -maxdepth 1 -type d -printf "pin(\"@@%P\")\n" > vendor_dir/VENDOR.bazel
   '';
