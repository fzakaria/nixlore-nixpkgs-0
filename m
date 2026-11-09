From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comby: 1.8.1-unstable-2026-06-08 -> 1.8.1-unstable-2026-11-06
Date: Mon, 09 Nov 2026 11:43:58 +0000
Message-ID: <585404.patch.b40d262f48da@nixpkgs.nixlore.dev>
In-Reply-To: <585404@nixpkgs.nixlore.dev>
References: <585404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585404/commits/b40d262f48daec08f6f95b9f745eaa927a44019f
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pre-release update removes the ocaml_pcre dependency.
---
 pkgs/by-name/co/comby/package.nix        | 103 ++++++++++++++++++++++
 pkgs/development/tools/comby/default.nix | 105 -----------------------
 pkgs/top-level/all-packages.nix          |   2 -
 3 files changed, 103 insertions(+), 107 deletions(-)
 create mode 100644 pkgs/by-name/co/comby/package.nix
 delete mode 100644 pkgs/development/tools/comby/default.nix

diff --git a/pkgs/by-name/co/comby/package.nix b/pkgs/by-name/co/comby/package.nix
new file mode 100644
index 000000000000..87d0026464e0
--- /dev/null
+++ b/pkgs/by-name/co/comby/package.nix
@@ -0,0 +1,103 @@
+{
+  ocamlPackages,
+  fetchFromGitHub,
+  lib,
+  zlib,
+  pkg-config,
+  cacert,
+  gmp,
+  libev,
+  autoconf,
+  sqlite,
+}:
+let
+  mkCombyPackage =
+    {
+      pname,
+      extraBuildInputs ? [ ],
+      extraNativeInputs ? [ ],
+      preConfigure ? "",
+    }:
+    ocamlPackages.buildDunePackage {
+      inherit pname preConfigure;
+      version = "1.8.1-unstable-2026-11-06";
+      doCheck = true;
+
+      src = fetchFromGitHub {
+        owner = "comby-tools";
+        repo = "comby";
+        rev = "a49be8ef83592bcc392c1bd188a66b9bea9d88e1";
+        hash = "sha256-tVbJwCjEHAiehpMb6teQH+3Jn192gNjMUIqW+oRkgQg=";
+      };
+
+      nativeBuildInputs = extraNativeInputs;
+
+      buildInputs = [
+        ocamlPackages.core
+        ocamlPackages.core_kernel
+        ocamlPackages.core_unix
+        ocamlPackages.ppx_deriving
+        ocamlPackages.ppx_deriving_yojson
+      ]
+      ++ extraBuildInputs;
+
+      nativeCheckInputs = [ cacert ];
+
+      meta = {
+        description = "Tool for searching and changing code structure";
+        mainProgram = "comby";
+        license = lib.licenses.asl20;
+        homepage = "https://comby.dev";
+      };
+    };
+
+  combyKernel = mkCombyPackage {
+    pname = "comby-kernel";
+    extraBuildInputs = [
+      ocamlPackages.bigstringaf
+    ];
+    # tests cannot be built until all of comby is built
+    preConfigure = ''
+      rm src test -r
+    '';
+
+  };
+  combySemantic = mkCombyPackage {
+    pname = "comby-semantic";
+    extraBuildInputs = [ ocamlPackages.cohttp-lwt-unix ];
+    # tests cannot be built until all of comby is built
+    preConfigure = ''
+      rm src test -r
+    '';
+
+  };
+in
+mkCombyPackage {
+  pname = "comby";
+
+  extraBuildInputs = [
+    zlib
+    gmp
+    libev
+    sqlite
+    ocamlPackages.shell # This input must appear before `parany` or any other input that propagates `ocamlnet`
+    ocamlPackages.lwt
+    ocamlPackages.patience_diff
+    ocamlPackages.toml
+    ocamlPackages.cohttp-lwt-unix
+    ocamlPackages.parany
+    ocamlPackages.conduit-lwt-unix
+    ocamlPackages.lwt_react
+    ocamlPackages.tar-unix
+    ocamlPackages.cstruct-lwt
+    ocamlPackages.dune-configurator
+    combyKernel
+    combySemantic
+  ];
+
+  extraNativeInputs = [
+    autoconf
+    pkg-config
+  ];
+
+}
diff --git a/pkgs/development/tools/comby/default.nix b/pkgs/development/tools/comby/default.nix
deleted file mode 100644
index 408c8e400574..000000000000
--- a/pkgs/development/tools/comby/default.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  ocamlPackages,
-  fetchFromGitHub,
-  lib,
-  zlib,
-  pkg-config,
-  cacert,
-  gmp,
-  libev,
-  autoconf,
-  sqlite,
-}:
-let
-  mkCombyPackage =
-    {
-      pname,
-      extraBuildInputs ? [ ],
-      extraNativeInputs ? [ ],
-      preConfigure ? "",
-    }:
-    ocamlPackages.buildDunePackage {
-      inherit pname preConfigure;
-      version = "1.8.1-unstable-2026-06-08";
-      doCheck = true;
-
-      src = fetchFromGitHub {
-        owner = "comby-tools";
-        repo = "comby";
-        rev = "3b6bdff7bc3b50361b621da9db030152772e7e6b";
-        hash = "sha256-1BbsHnvJ/h99zZb5qKlQpXMsV5xW0idpJWt/SQEOd6M=";
-      };
-
-      nativeBuildInputs = extraNativeInputs;
-
-      buildInputs = [
-        ocamlPackages.core
-        ocamlPackages.core_kernel
-        ocamlPackages.core_unix
-        ocamlPackages.ppx_deriving
-        ocamlPackages.ppx_deriving_yojson
-      ]
-      ++ extraBuildInputs;
-
-      nativeCheckInputs = [ cacert ];
-
-      meta = {
-        description = "Tool for searching and changing code structure";
-        mainProgram = "comby";
-        license = lib.licenses.asl20;
-        homepage = "https://comby.dev";
-      };
-    };
-
-  combyKernel = mkCombyPackage {
-    pname = "comby-kernel";
-    extraBuildInputs = [
-      ocamlPackages.ocaml_pcre
-      ocamlPackages.bigstringaf
-    ];
-    # tests cannot be built until all of comby is built
-    preConfigure = ''
-      rm src test -r
-    '';
-
-  };
-  combySemantic = mkCombyPackage {
-    pname = "comby-semantic";
-    extraBuildInputs = [ ocamlPackages.cohttp-lwt-unix ];
-    # tests cannot be built until all of comby is built
-    preConfigure = ''
-      rm src test -r
-    '';
-
-  };
-in
-mkCombyPackage {
-  pname = "comby";
-
-  extraBuildInputs = [
-    zlib
-    gmp
-    libev
-    sqlite
-    ocamlPackages.shell # This input must appear before `parany` or any other input that propagates `ocamlnet`
-    ocamlPackages.lwt
-    ocamlPackages.patience_diff
-    ocamlPackages.toml
-    ocamlPackages.cohttp-lwt-unix
-    ocamlPackages.parany
-    ocamlPackages.conduit-lwt-unix
-    ocamlPackages.lwt_react
-    ocamlPackages.tar-unix
-    ocamlPackages.ocaml_pcre
-    ocamlPackages.cstruct-lwt
-    ocamlPackages.dune-configurator
-    combyKernel
-    combySemantic
-  ];
-
-  extraNativeInputs = [
-    autoconf
-    pkg-config
-  ];
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ecf0dc0a4b29..16f763fffbec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2954,8 +2954,6 @@ with pkgs;
   clangStdenv = if stdenv.cc.isClang then stdenv else lowPrio llvmPackages.stdenv;
   libcxxStdenv = if stdenv.hostPlatform.isDarwin then stdenv else lowPrio llvmPackages.libcxxStdenv;
 
-  comby = callPackage ../development/tools/comby { };
-
   inherit (rocqPackages_9_2) compcert;
 
   corretto11 = javaPackages.compiler.corretto11;
