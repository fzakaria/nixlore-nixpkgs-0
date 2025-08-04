From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opam: 2.3.0 -> 2.4.1
Date: Mon, 04 Aug 2025 05:32:24 +0000
Message-ID: <430828.patch.9d62a6e4a76b@nixpkgs.nixlore.dev>
In-Reply-To: <430828@nixpkgs.nixlore.dev>
References: <430828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430828/commits/9d62a6e4a76b181b56720285e7b88bb6f552cd84
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ocaml/opam/releases/tag/2.4.0
https://github.com/ocaml/opam/releases/tag/2.4.1
---
 .../ocaml-modules/opam-core/default.nix       |  2 ++
 pkgs/development/tools/ocaml/opam/default.nix | 10 ++----
 .../tools/ocaml/opam/opam-shebangs.patch      | 31 ++++++++-----------
 3 files changed, 17 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/ocaml-modules/opam-core/default.nix b/pkgs/development/ocaml-modules/opam-core/default.nix
index 0cb568cd2dfc..68ff88c28683 100644
--- a/pkgs/development/ocaml-modules/opam-core/default.nix
+++ b/pkgs/development/ocaml-modules/opam-core/default.nix
@@ -4,6 +4,7 @@
   opam,
   jsonm,
   ocamlgraph,
+  patch,
   re,
   sha,
   swhid_core,
@@ -20,6 +21,7 @@ buildDunePackage {
     ocamlgraph
     uutf
     re
+    patch
     sha
     swhid_core
   ];
diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
index e2e6e99fb8eb..4198995392f7 100644
--- a/pkgs/development/tools/ocaml/opam/default.nix
+++ b/pkgs/development/tools/ocaml/opam/default.nix
@@ -15,11 +15,11 @@ assert lib.versionAtLeast ocaml.version "4.08.0";
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opam";
-  version = "2.3.0";
+  version = "2.4.1";
 
   src = fetchurl {
     url = "https://github.com/ocaml/opam/releases/download/${finalAttrs.version}/opam-full-${finalAttrs.version}.tar.gz";
-    hash = "sha256-UGunaGXcMVtn35qonnq9XBqJen8KkteyaUl0/cUys0Y=";
+    hash = "sha256-xNBTApeTxxTk5zQLEVdCjA+QeDWF+xfzUVgkemQEZ9k=";
   };
 
   strictDeps = true;
@@ -38,12 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ./opam-shebangs.patch ];
 
-  preConfigure = ''
-    # Fix opam sandboxing on nixos. Remove after opam >= 2.4.0 is released
-    substituteInPlace src/state/shellscripts/bwrap.sh \
-      --replace-fail 'for dir in /*; do' 'for dir in /{*,run/current-system/sw}; do'
-  '';
-
   configureFlags = [
     "--with-vendored-deps"
     "--with-mccs"
diff --git a/pkgs/development/tools/ocaml/opam/opam-shebangs.patch b/pkgs/development/tools/ocaml/opam/opam-shebangs.patch
index 12b66d1ebb86..87cc19450bef 100644
--- a/pkgs/development/tools/ocaml/opam/opam-shebangs.patch
+++ b/pkgs/development/tools/ocaml/opam/opam-shebangs.patch
@@ -1,8 +1,8 @@
 diff --git a/src/client/opamInitDefaults.ml b/src/client/opamInitDefaults.ml
-index eca13a7c..1fd66f43 100644
+index 5e6456023c..861b499402 100644
 --- a/src/client/opamInitDefaults.ml
 +++ b/src/client/opamInitDefaults.ml
-@@ -42,16 +42,20 @@ let eval_variables = [
+@@ -38,6 +38,9 @@
  let os_filter os =
    FOp (FIdent ([], OpamVariable.of_string "os", None), `Eq, FString os)
  
@@ -12,22 +12,17 @@ index eca13a7c..1fd66f43 100644
  let linux_filter = os_filter "linux"
  let macos_filter = os_filter "macos"
  let openbsd_filter = os_filter "openbsd"
- let freebsd_filter = os_filter "freebsd"
- let netbsd_filter = os_filter "netbsd"
- let dragonflybsd_filter = os_filter "dragonfly"
- let not_open_free_bsd_filter =
-   FNot (FOr (openbsd_filter,  freebsd_filter))
- let win32_filter = os_filter "win32"
+@@ -51,6 +54,7 @@
  let not_win32_filter =
    FOp (FIdent ([], OpamVariable.of_string "os", None), `Neq, FString "win32")
  let sandbox_filter = FOr (linux_filter, macos_filter)
 +let nixos_filter = os_distribution_filter "nixos"
  
- let gpatch_filter =
-   FOr (FOr (openbsd_filter, netbsd_filter),
-        FOr (freebsd_filter, dragonflybsd_filter))
- let patch_filter = FNot gpatch_filter
-@@ -79,4 +81,9 @@ let wrappers ~sandboxing () =
+ let gtar_filter = openbsd_filter
+ let tar_filter = FNot gtar_filter
+@@ -69,6 +73,11 @@
+ 
+ let wrappers ~sandboxing () =
    let w = OpamFile.Wrappers.empty in
 +  let w = { w with
 +            OpamFile.Wrappers.
@@ -37,7 +32,7 @@ index eca13a7c..1fd66f43 100644
    if sandboxing then
      List.fold_left OpamFile.Wrappers.(fun w -> function
          | `build wrap_build -> { w with wrap_build }
-@@ -113,6 +122,7 @@ let required_tools ~sandboxing () =
+@@ -147,6 +156,7 @@
  let init_scripts () = [
    ("sandbox.sh", OpamScript.bwrap), Some bwrap_filter;
    ("sandbox.sh", OpamScript.sandbox_exec), Some macos_filter;
@@ -46,17 +41,17 @@ index eca13a7c..1fd66f43 100644
  
  module I = OpamFile.InitConfig
 diff --git a/src/state/opamScript.mli b/src/state/opamScript.mli
-index 03449970..83de0b53 100644
+index 8bfe74d0e3..84f6b688fb 100644
 --- a/src/state/opamScript.mli
 +++ b/src/state/opamScript.mli
-@@ -20,3 +20,4 @@ val env_hook : string
+@@ -20,3 +20,4 @@
  val env_hook_zsh : string
  val env_hook_csh : string
  val env_hook_fish : string
 +val patch_shebangs : string
 diff --git a/src/state/shellscripts/patch_shebangs.sh b/src/state/shellscripts/patch_shebangs.sh
-new file mode 100755
-index 00000000..3ea84e2d
+new file mode 100644
+index 0000000000..e74a559702
 --- /dev/null
 +++ b/src/state/shellscripts/patch_shebangs.sh
 @@ -0,0 +1,73 @@
