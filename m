From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ctypes_stubs_js: remove at 0.1
Date: Fri, 18 Jul 2025 20:13:23 +0000
Message-ID: <426476.patch.3d30418b541f@nixpkgs.nixlore.dev>
In-Reply-To: <426476@nixpkgs.nixlore.dev>
References: <426476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426476/commits/3d30418b541ff502ad024e64fc47b4c4c5d07a38
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ctypes_stubs_js/default.nix | 48 -------------------
 pkgs/top-level/ocaml-packages.nix             |  4 --
 2 files changed, 52 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix

diff --git a/pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix b/pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix
deleted file mode 100644
index d80c1c5f3d10..000000000000
--- a/pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  fetchFromGitLab,
-  buildDunePackage,
-  integers_stubs_js,
-  ctypes,
-  ppx_expect,
-  js_of_ocaml-compiler,
-  nodejs,
-  stdenv,
-}:
-
-buildDunePackage rec {
-  pname = "ctypes_stubs_js";
-  version = "0.1";
-
-  minimalOCamlVersion = "4.08";
-
-  src = fetchFromGitLab {
-    owner = "nomadic-labs";
-    repo = pname;
-    rev = version;
-    hash = "sha256-OJIzg2hnwkXkQHd4bRR051eLf4HNWa/XExxbj46SyUs=";
-  };
-
-  propagatedBuildInputs = [ integers_stubs_js ];
-  nativeCheckInputs = [
-    nodejs
-    (
-      if lib.versionAtLeast js_of_ocaml-compiler.version "6.0" then
-        js_of_ocaml-compiler.override { version = "5.9.1"; }
-      else
-        js_of_ocaml-compiler
-    )
-  ];
-  checkInputs = [
-    ctypes
-    ppx_expect
-  ];
-  doCheck = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
-
-  meta = {
-    description = "Js_of_ocaml Javascript stubs for the OCaml ctypes library";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bezmuth ];
-    homepage = "https://gitlab.com/nomadic-labs/ctypes_stubs_js";
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 6a323c16944d..e29e116697ab 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -324,10 +324,6 @@ let
 
         ctypes-foreign = callPackage ../development/ocaml-modules/ctypes/foreign.nix { };
 
-        ctypes_stubs_js = callPackage ../development/ocaml-modules/ctypes_stubs_js {
-          inherit (pkgs) nodejs;
-        };
-
         cudf = callPackage ../development/ocaml-modules/cudf { };
 
         curly = callPackage ../development/ocaml-modules/curly {
