From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/36] rocmPackages.hipsparselt: add hipblaslt device-library/stinkytofu sources
Date: Wed, 14 Oct 2026 04:44:01 +0000
Message-ID: <573885.patch.69f78ea35967@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/69f78ea3596783cfb29af1d4ebc1deae43e617a4
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ROCm 10 hipsparselt configures hipBLASLt's CMakeLists (for rocisa), which
needs library/include/hipblaslt-version.h.in and add_subdirectory's
shared/stinkytofu. Extend the sparse checkout and work around
stinkytofu's include(ClangTidy) from the omitted top-level cmake dir.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 .../rocm-modules/hipsparselt/default.nix      | 31 +++++++++++++++++--
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/hipsparselt/default.nix b/pkgs/development/rocm-modules/hipsparselt/default.nix
index 9cd7c710a6d6..03f8ff60c538 100644
--- a/pkgs/development/rocm-modules/hipsparselt/default.nix
+++ b/pkgs/development/rocm-modules/hipsparselt/default.nix
@@ -43,27 +43,52 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipsparselt${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-Al/0yZPn/wqtBFQU1FcGoSquDMObk6HQ3D5sSh5biHg=";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
+    hash = "sha256-pJvsJv007YCXR4YiOq3qFWlcDFoGxwKovNSk0Mjxnes=";
     sparseCheckout = [
       "projects/hipsparselt"
       "projects/hipblaslt/tensilelite"
       "projects/hipblaslt/cmake"
       "projects/hipblaslt/device-library"
+      # hipsparselt configures hipBLASLt's CMakeLists (for rocisa), whose
+      # configure_file needs library/include/hipblaslt-version.h.in
+      # (248K of headers only — not the ~476M library yaml tree).
+      "projects/hipblaslt/library/include"
       "shared/origami"
+      # rocisa (tensilelite/rocisa/CMakeLists.txt) add_subdirectory's stinkytofu
+      "shared/stinkytofu"
     ];
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipsparselt";
 
+  # stinkytofu (pulled in as a rocisa sibling) unconditionally include(ClangTidy)s
+  # from the monorepo top-level cmake/ dir, which our sparseCheckout omits (lint
+  # target we never build). Drop it (same ClangTidy fix as hipBLASLt).
+  postPatch = ''
+    substituteInPlace ../../shared/stinkytofu/CMakeLists.txt \
+      --replace-fail 'include(ClangTidy)' "" \
+      --replace-fail 'add_clang_tidy_custom_target()' ""
+  '';
+
   env.CXX = compiler;
   env.ROCM_PATH = "${clr}";
   env.TENSILE_ROCM_ASSEMBLER_PATH = lib.getExe' clr "amdclang++";
   env.TENSILE_GEN_ASSEMBLY_TOOLCHAIN = lib.getExe' clr "amdclang++";
+  # tensilelite's HelperKernelCache defaults its cache dir to
+  # $HOME/.tensile/helper_cache; the Nix sandbox $HOME (/homeless-shelter) is
+  # unwritable, so store() -> mkdir raises PermissionError right after codegen
+  # (same failure as hipBLASLt). Disable the Nix-useless cross-invocation cache
+  # and point HOME at $TMPDIR belt-and-suspenders.
+  env.TENSILE_DISABLE_HELPER_CACHE = "1";
+  preBuild = ''
+    export HOME=$TMPDIR
+  '';
+
   requiredSystemFeatures = [ "big-parallel" ];
 
   __structuredAttrs = true;
