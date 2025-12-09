From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.goblint-cil: init at 2.0.6
Date: Tue, 09 Dec 2025 16:00:15 +0000
Message-ID: <467888.c3633024005@nixpkgs.nixlore.dev>
In-Reply-To: <467888@nixpkgs.nixlore.dev>
References: <467888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467888#issuecomment-3633024005
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the binary cilly and cilly.native doesnt work, i think you need do some wrapping

```console
$ ./result/bin/cilly --help
Error: nu::shell::io::not_found

  × Not found
  ╰─▶   × Could not spawn foreground child: No such file or directory (os error 2)

   ╭────
 1 │ crates/nu-command/src/system/run_external.rs:284:49
   · ─────────────────────────┬─────────────────────────
   ·                          ╰── Not found
   ╰────

$ ./result/bin/cilly.native --help
Error: findlib: no such package goblint-cil.

Fatal error: exception GoblintCil__Errormsg.Error
```

also some changes (maybe also add cilly to `mainProgram` after fixing it):
```diff
diff --git i/pkgs/development/ocaml-modules/goblint-cil/default.nix w/pkgs/development/ocaml-modules/goblint-cil/default.nix
index b3ea8b170cff..b6e39edfd187 100644
--- i/pkgs/development/ocaml-modules/goblint-cil/default.nix
+++ w/pkgs/development/ocaml-modules/goblint-cil/default.nix
@@ -1,11 +1,8 @@
 {
   lib,
-  stdenv,
   buildDunePackage,
-  ocaml,
   fetchFromGitHub,
   cppo,
-  batteries,
   dune-configurator,
   findlib,
   ppx_deriving_yojson,
@@ -23,13 +20,15 @@ buildDunePackage (finalAttrs: {
     hash = "sha256-EA/ajGwDkRDXlKpDBL1EVBJqmFoLhh/MP8sZEBmyK1Q=";
   };

+  buildInputs = [
+    dune-configurator
+  ];
+
   nativeBuildInputs = [
     cppo
   ];

   propagatedBuildInputs = [
-    batteries
-    dune-configurator
     findlib
     ppx_deriving_yojson
     zarith
```
