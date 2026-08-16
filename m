From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] ocamlPackages.ez_opam_file: init at 0.1.0
Date: Sun, 16 Aug 2026 07:19:50 +0000
Message-ID: <553241.patch.a1b255efb567@nixpkgs.nixlore.dev>
In-Reply-To: <553241@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241/commits/a1b255efb5679ac288a4618318d86c3f3f5320c6
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ez_opam_file/default.nix    | 39 ++++++++++++++++++
 .../ez_opam_file/fix_version_check.patch      | 41 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  1 +
 3 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ez_opam_file/default.nix
 create mode 100644 pkgs/development/ocaml-modules/ez_opam_file/fix_version_check.patch

diff --git a/pkgs/development/ocaml-modules/ez_opam_file/default.nix b/pkgs/development/ocaml-modules/ez_opam_file/default.nix
new file mode 100644
index 000000000000..b71dae6d1fa9
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ez_opam_file/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  ppx_inline_test,
+  ppx_expect,
+  opam-file-format,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ez_opam_file";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OCamlPro";
+    repo = "ez_opam_file";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-L8IjDrmaA88sE43hTvMyJrSg7LqMD/UvTJdPsL+mq4g=";
+  };
+
+  patches = [ ./fix_version_check.patch ];
+
+  propagatedBuildInputs = [
+    ppx_inline_test
+    ppx_expect
+    opam-file-format
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Compatibility library for opam-file-format";
+    homepage = "https://github.com/OCamlPro/ez_opam_file";
+    license = lib.licenses.WITH lib.licenses.lgpl21Only lib.licenses.ocamlLgplLinkingException;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+  };
+})
diff --git a/pkgs/development/ocaml-modules/ez_opam_file/fix_version_check.patch b/pkgs/development/ocaml-modules/ez_opam_file/fix_version_check.patch
new file mode 100644
index 000000000000..c4cb4eb5fea2
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ez_opam_file/fix_version_check.patch
@@ -0,0 +1,41 @@
+diff --git a/src/ez_opam_file/dune b/src/ez_opam_file/dune
+index 2d4f448..8430268 100644
+--- a/src/ez_opam_file/dune
++++ b/src/ez_opam_file/dune
+@@ -1,35 +1,11 @@
+-(* -*- tuareg -*- *)
+-
+-let () =
+-  let version = ref "new" in
+-  let dir = Sys.getenv "OPAM_SWITCH_PREFIX" in
+-  let packages_dir = dir ^ "/.opam-switch/packages" in
+-  let packages = Sys.readdir packages_dir in
+-  Array.iter (fun package ->
+-    try
+-       let pos = String.index package '.' in
+-       let name = String.sub package 0 pos in
+-       let vers = String.sub package
+-          (pos+1) (String.length package - pos - 1) in
+-       if name = "opam-file-format" && vers < "2.1.1" then version := "old"
+-    with _ ->
+-      Printf.eprintf "package %s\n%!" package
+- ) packages;
+-
+- let version = !version in
+-  Printf.kprintf
+-    Jbuild_plugin.V1.send
+-{|
+ (library
+   (name ez_opam_file)
+   (public_name ez_opam_file)
+   (wrapped true)
+   (libraries opam-file-format
+-    (select v1.ml from ( -> v1.%s.ml))
++    (select v1.ml from ( -> v1.new.ml))
+     )
+   )
+ 
+ (documentation
+   (package ez_opam_file))
+-|}
+-version
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 4df10fe00ccf..84f225229bda 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -613,6 +613,7 @@ let
         ez_api = callPackage ../development/ocaml-modules/ez_api { };
         ez_cmdliner = callPackage ../development/ocaml-modules/ez_cmdliner { };
         ez_file = callPackage ../development/ocaml-modules/ez_file { };
+        ez_opam_file = callPackage ../development/ocaml-modules/ez_opam_file { };
         ez_subst = callPackage ../development/ocaml-modules/ez_subst { };
 
         ezgzip = callPackage ../development/ocaml-modules/ezgzip { };
