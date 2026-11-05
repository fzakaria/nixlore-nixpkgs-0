From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] go: add tests for static success and correct interpreter
Date: Thu, 05 Nov 2026 18:48:11 +0000
Message-ID: <583737.patch.dce670ab1f59@nixpkgs.nixlore.dev>
In-Reply-To: <583737@nixpkgs.nixlore.dev>
References: <583737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583737/commits/dce670ab1f5967cc8fb8c3e076d7ca5412ad7d70
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

static-treefmt fails if the first commit is not included.
cross-hello-interp fails if #588476 is not in the branch, CGO=0, and PIE is enabled.
native-hello-interp fails if GO_LDSO is not set in the compiler derivation.
---
 pkgs/development/compilers/go/tests.nix | 36 +++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/pkgs/development/compilers/go/tests.nix b/pkgs/development/compilers/go/tests.nix
index 4f433a303f3a..63615a640e36 100644
--- a/pkgs/development/compilers/go/tests.nix
+++ b/pkgs/development/compilers/go/tests.nix
@@ -3,6 +3,9 @@
   stdenv,
   go,
   buildGoModule,
+  pkgsStatic,
+  pkgsCross,
+  file,
   # A package that relies on CGO
   skopeo,
   testers,
@@ -10,10 +13,16 @@
   bintools,
   # A package with CGO_ENABLED=0
   uplosi,
+  hello-go,
 }:
 let
   skopeo' = skopeo.override { buildGoModule = buildGoModule; };
   uplosi' = uplosi.override { buildGoModule = buildGoModule; };
+  hello' = hello-go.override { inherit buildGoModule; };
+  # For the packages which are cross, we can't override because the buildGoModule is configured for our native platform
+  treefmt' = pkgsStatic.treefmt;
+  helloCross =
+    pkgsCross.${if stdenv.hostPlatform.isx86_64 then "aarch64-multiplatform" else "gnu64"}.hello-go;
   expectedCgoEnabledType = "DYN";
   expectedCgoDisabledType = "EXE";
 in
@@ -25,6 +34,33 @@ in
     version = "go${go.version}";
   };
   uplosi = testers.testVersion { package = uplosi'; };
+
+  static-treefmt = testers.testVersion {
+    package = treefmt';
+    version = "v${treefmt'.version}";
+  };
+
+  cross-hello-interp = runCommand "cross-hello-interp" { nativeBuildInputs = [ file ]; } ''
+    bin="${lib.getExe helloCross}"
+
+    if file $bin | grep -Eq "interpreter /lib(64)?/ld"; then
+      echo "ERROR: $bin has a generic interpreter, instead of the expected /nix/store interpreter"
+      exit 1
+    fi
+
+    touch $out
+  '';
+
+  native-hello-interp = runCommand "native-hello-interp" { nativeBuildInputs = [ file ]; } ''
+    bin="${lib.getExe hello'}"
+
+    if file $bin | grep -Eq "interpreter /lib(64)?/ld"; then
+      echo "ERROR: $bin has a generic interpreter, instead of the expected /nix/store interpreter"
+      exit 1
+    fi
+
+    touch $out
+  '';
 }
 # bin type tests assume ELF file + linux-specific exe types
 // lib.optionalAttrs stdenv.hostPlatform.isLinux {
