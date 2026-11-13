From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.ppx_cstubs: remove broken
Date: Fri, 13 Nov 2026 02:10:21 +0000
Message-ID: <587471.patch.5f1ac16f185a@nixpkgs.nixlore.dev>
In-Reply-To: <587471@nixpkgs.nixlore.dev>
References: <587471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587471/commits/5f1ac16f185ae63ac0435626da0382958a7ec32c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ppx_cstubs/default.nix      | 65 -------------------
 .../ocaml-modules/ppx_cstubs/ppxlib.patch     | 22 -------
 pkgs/top-level/ocaml-packages.nix             |  2 -
 3 files changed, 89 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/ppx_cstubs/default.nix
 delete mode 100644 pkgs/development/ocaml-modules/ppx_cstubs/ppxlib.patch

diff --git a/pkgs/development/ocaml-modules/ppx_cstubs/default.nix b/pkgs/development/ocaml-modules/ppx_cstubs/default.nix
deleted file mode 100644
index 46d7a6c140db..000000000000
--- a/pkgs/development/ocaml-modules/ppx_cstubs/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  ocaml,
-  fetchFromGitHub,
-  buildDunePackage,
-  bigarray-compat,
-  containers,
-  cppo,
-  ctypes,
-  integers,
-  num,
-  ppxlib,
-  re,
-  findlib,
-}:
-
-buildDunePackage (finalAttrs: {
-  pname = "ppx_cstubs";
-  version = "0.7.0";
-
-  env =
-    # Fix build with gcc15
-    lib.optionalAttrs
-      (
-        lib.versionAtLeast ocaml.version "4.10" && lib.versionOlder ocaml.version "4.14"
-        || lib.versions.majorMinor ocaml.version == "5.0"
-      )
-      {
-        NIX_CFLAGS_COMPILE = "-std=gnu11";
-      };
-
-  src = fetchFromGitHub {
-    owner = "fdopen";
-    repo = "ppx_cstubs";
-    rev = finalAttrs.version;
-    hash = "sha256-qMmwRWCIfNyhCQYPKLiufnb57sTR3P+WInOqtPDywFs=";
-  };
-
-  patches = [ ./ppxlib.patch ];
-
-  nativeBuildInputs = [ cppo ];
-
-  buildInputs = [
-    bigarray-compat
-    containers
-    findlib
-    integers
-    num
-    ppxlib
-    re
-  ];
-
-  propagatedBuildInputs = [
-    ctypes
-  ];
-
-  meta = {
-    homepage = "https://github.com/fdopen/ppx_cstubs";
-    changelog = "https://github.com/fdopen/ppx_cstubs/raw/${finalAttrs.version}/CHANGES.md";
-    description = "Preprocessor for easier stub generation with ocaml-ctypes";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = [ lib.maintainers.osener ];
-    broken = lib.versionAtLeast ocaml.version "5.2";
-  };
-})
diff --git a/pkgs/development/ocaml-modules/ppx_cstubs/ppxlib.patch b/pkgs/development/ocaml-modules/ppx_cstubs/ppxlib.patch
deleted file mode 100644
index 14cc08991e70..000000000000
--- a/pkgs/development/ocaml-modules/ppx_cstubs/ppxlib.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/src/internal/ppxc__script_real.ml b/src/internal/ppxc__script_real.ml
-index 392f2a5..d950fc9 100644
---- a/src/internal/ppxc__script_real.ml
-+++ b/src/internal/ppxc__script_real.ml
-@@ -168,7 +168,7 @@ module C_content_make (E : Empty) = struct
-     if cnt = 0 then None else Some (String.concat "\n\n" l)
- end
- 
--module C_content_phase0 = C_content_make ()
-+module C_content_phase0 = C_content_make (struct end)
- 
- module type Const_common_s = sig
-   include module type of C_content_phase0
-@@ -300,7 +300,7 @@ module Const_phase0 = struct
-     else C_content_phase0.add_extract_source s2 loc exn f
- end
- 
--module C_content = C_content_make ()
-+module C_content = C_content_make (struct end)
- 
- module Const = struct
-   include Const_common (C_content)
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index a5cb126c6e60..9a16055fb9c0 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1824,8 +1824,6 @@ let
 
         ppx_cstruct = callPackage ../development/ocaml-modules/cstruct/ppx.nix { };
 
-        ppx_cstubs = callPackage ../development/ocaml-modules/ppx_cstubs { };
-
         ppx_derivers = callPackage ../development/ocaml-modules/ppx_derivers { };
 
         ppx_deriving = callPackage ../development/ocaml-modules/ppx_deriving { };
