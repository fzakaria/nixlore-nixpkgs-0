From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildBazelPackage: keep bazel_7 derivations unchanged
Date: Sun, 25 Oct 2026 18:02:19 +0000
Message-ID: <578925.patch.e4452cdec13b@nixpkgs.nixlore.dev>
In-Reply-To: <578925@nixpkgs.nixlore.dev>
References: <578925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578925/commits/e4452cdec13bb9cddafd5196a45c9c0c6d3b490f
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To do this, we only pass the new Bazel 8+ flags when Bazel is 8+.

  --repository_cache=
  --incompatible_strict_action_env
  --vendor_dir

The flags go through bazelFlags, so bazelCmd and buildPhase are unchanged.

I verified that the output paths of all bazel_7 consumers stay the same.
---
 .../build-bazel-package/default.nix           | 38 +++++++++----------
 1 file changed, 18 insertions(+), 20 deletions(-)

diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
index 098321839d1f..a53b9ea39cad 100644
--- a/pkgs/build-support/build-bazel-package/default.nix
+++ b/pkgs/build-support/build-bazel-package/default.nix
@@ -66,9 +66,14 @@ let
       "strictActionEnv"
     ]
     // {
+      bazelFlags =
+        lib.optionals (!useNixHacks) [
+          "--repository_cache="
+          "--incompatible_strict_action_env=${lib.boolToString strictActionEnv}"
+        ]
+        ++ bazelFlags;
       inherit
         name
-        bazelFlags
         bazelBuildFlags
         bazelTestFlags
         bazelRunFlags
@@ -99,11 +104,6 @@ let
     lib.optionalString (targets != [ ]) ''
       concatTo bazelFlagsArray bazelFlags
 
-      vendorFlags=()
-      if [ -d "$bazelUserRoot/vendor_dir" ]; then
-        vendorFlags=( "--vendor_dir=$bazelUserRoot/vendor_dir" )
-      fi
-
       # See footnote called [USER and BAZEL_USE_CPP_ONLY_TOOLCHAIN variables]
       BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 \
       USER=homeless-shelter \
@@ -113,9 +113,6 @@ let
         --output_user_root="$bazelUserRoot" \
         ${cmd} \
         --curses=no \
-        --repository_cache= \
-        --incompatible_strict_action_env=${lib.boolToString strictActionEnv} \
-        "''${vendorFlags[@]}" \
         "''${copts[@]}" \
         "''${host_copts[@]}" \
         "''${linkopts[@]}" \
@@ -348,6 +345,18 @@ stdenv.mkDerivation (
         fi
         echo "pin(\"@@$name\")" >> "$bazelUserRoot/vendor_dir/VENDOR.bazel"
       done
+      bazelFlagsArray+=( "--vendor_dir=$bazelUserRoot/vendor_dir" )
+
+      # Ensure Bazel extracts its embedded binaries and patch their shebangs
+      # (e.g. tools/test/test-setup.sh and tools/test/generate-xml.sh).
+      BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 \
+      USER=homeless-shelter \
+      bazel \
+        --batch \
+        --output_base="$bazelOut" \
+        --output_user_root="$bazelUserRoot" \
+        info install_base >/dev/null
+      patchShebangs "$bazelUserRoot/install" >/dev/null
     '';
 
     buildPhase =
@@ -379,17 +388,6 @@ stdenv.mkDerivation (
           done
         fi
 
-        # Ensure Bazel extracts its embedded binaries and patch their shebangs
-        # (e.g. tools/test/test-setup.sh and tools/test/generate-xml.sh).
-        BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 \
-        USER=homeless-shelter \
-        bazel \
-          --batch \
-          --output_base="$bazelOut" \
-          --output_user_root="$bazelUserRoot" \
-          info install_base >/dev/null
-        patchShebangs "$bazelUserRoot/install" >/dev/null
-
         ${bazelCmd {
           cmd = "test";
           additionalFlags = [
