From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opam: 2.3.0 -> 2.4.1
Date: Fri, 18 Jul 2025 13:39:24 +0000
Message-ID: <426371.c3089517749@nixpkgs.nixlore.dev>
In-Reply-To: <426371@nixpkgs.nixlore.dev>
References: <426371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426371#issuecomment-3089517749
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I also wanted to send a PR for this, but you were a bit quicker :). I think the `opam-shebangs` patch needs to be updated too, otherwise the build fails with:
```
┃        > Running phase: patchPhase
┃        > applying patch /nix/store/w4wybz3h9fn1a0hqz0fh6g99y6m0p1cw-opam-shebangs.patch
┃        > patching file src/client/opamInitDefaults.ml
┃        > Hunk #1 FAILED at 42.
┃        > 1 out of 1 hunk FAILED -- saving rejects to file src/client/opamInitDefaults.ml.rej
┃        > patching file src/state/opamScript.mli
┃        > patching file src/state/shellscripts/patch_shebangs.sh
┃        For full logs, run 'nix log /nix/store/6jnmgcdkbr3wv24g7d0r0gbs4fv3apdc-opam-2.4.0.drv'.
```

This should work:

```diff
diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
index e6d761e19250..1bd1b33559b7 100644
--- a/pkgs/development/tools/ocaml/opam/default.nix
+++ b/pkgs/development/tools/ocaml/opam/default.nix
@@ -15,11 +15,11 @@ assert lib.versionAtLeast ocaml.version "4.08.0";
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opam";
-  version = "2.3.0";
+  version = "2.4.0";
 
   src = fetchurl {
     url = "https://github.com/ocaml/opam/releases/download/${finalAttrs.version}/opam-full-${finalAttrs.version}.tar.gz";
-    hash = "sha256-UGunaGXcMVtn35qonnq9XBqJen8KkteyaUl0/cUys0Y=";
+    hash = "sha256-EZ9B77EZLa019Ef78cYgL/wzEQXpSdKYCnXfjLLJMoI=";
   };
 
   strictDeps = true;
@@ -37,12 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
 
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
index 12b66d1ebb86..cc050bbe2fc0 100644
--- a/pkgs/development/tools/ocaml/opam/opam-shebangs.patch
+++ b/pkgs/development/tools/ocaml/opam/opam-shebangs.patch
@@ -2,7 +2,7 @@ diff --git a/src/client/opamInitDefaults.ml b/src/client/opamInitDefaults.ml
 index eca13a7c..1fd66f43 100644
 --- a/src/client/opamInitDefaults.ml
 +++ b/src/client/opamInitDefaults.ml
-@@ -42,16 +42,20 @@ let eval_variables = [
+@@ -38,6 +38,9 @@ let eval_variables =
  let os_filter os =
    FOp (FIdent ([], OpamVariable.of_string "os", None), `Eq, FString os)
  
@@ -12,32 +12,27 @@ index eca13a7c..1fd66f43 100644
  let linux_filter = os_filter "linux"
  let macos_filter = os_filter "macos"
  let openbsd_filter = os_filter "openbsd"
- let freebsd_filter = os_filter "freebsd"
- let netbsd_filter = os_filter "netbsd"
- let dragonflybsd_filter = os_filter "dragonfly"
- let not_open_free_bsd_filter =
-   FNot (FOr (openbsd_filter,  freebsd_filter))
- let win32_filter = os_filter "win32"
+@@ -51,6 +54,7 @@ let win32_filter = os_filter "win32"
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
+@@ -69,6 +73,11 @@ let sandbox_wrappers =
+ 
+ let wrappers ~sandboxing () =
    let w = OpamFile.Wrappers.empty in
 +  let w = { w with
-+            OpamFile.Wrappers.
-+            pre_build = [[CString "%{hooks}%/shebangs.sh", None], Some nixos_filter];
-+          }
++          OpamFile.Wrappers.
++          pre_build = [[CString "%{hooks}%/shebangs.sh", None], Some nixos_filter];
++        }
 +  in
    if sandboxing then
      List.fold_left OpamFile.Wrappers.(fun w -> function
          | `build wrap_build -> { w with wrap_build }
-@@ -113,6 +122,7 @@ let required_tools ~sandboxing () =
+@@ -147,6 +156,7 @@ let required_packages_for_cygwin =
  let init_scripts () = [
    ("sandbox.sh", OpamScript.bwrap), Some bwrap_filter;
    ("sandbox.sh", OpamScript.sandbox_exec), Some macos_filter;

```
