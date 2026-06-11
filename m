From: "John Muchovej" <jmuchovej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patch(`julia-modules`): add `pythonSupport` for optional Python
Date: Thu, 11 Jun 2026 16:05:29 +0000
Message-ID: <530775.patch.421d7d21399e@nixpkgs.nixlore.dev>
In-Reply-To: <530775@nixpkgs.nixlore.dev>
References: <530775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530775/commits/421d7d21399e10e5a7d7a188d8c18c4f512a9d2d
X-GitHub-Login: jmuchovej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`julia.withPackages` unconditionally wraps the resulting Julia with a
full `python3` (via `PYTHON{,HOME,PATH}`) -- so that packages bridging
to Python (e.g., `PyCall`, `PythonCall`, `CondaPkg`, etc.) find the
interpreter at runtime.

For common cases of pure-Julia closures, this is dead weight. e.g., on
Darwin, this is especially true: `python3`'s runtime closure pulls in
the Apple SDK plus `clang`/`llvm` toolchains (~1.3GB), via the compiler
reference kept in Python's `sysconfig`. For example,
`julia-bin.withPackages [ "JuliaFormatter" ]` is ~2.4GB on
`aarch64-darwin`, of which ~1.3GB is reachable *only* through the Python
wrapper. (`nix why-depends --all` shows a single edge: `env ->
julia-wrapped -> python3`.) The depot itself (in this instance) is
Python-free at runtime.

Since auto-detecting "needs no Python" could result in silent breakages
(including for transitive users), I opted for an explicit flag. (e.g.,
consider that `extraPythonPackages` only covers packages needing *extra*
`pip` deps (`matplotlib`, `sympy`, `xlrd`, etc.) – anyone using
`PyCall`/`PythonCall` still requires an interpreter even though it could
yield an empty list.

The explicit, overridable, `pythonSupport` defaults to `true` to retain
existing behavior, but if a downstream knows their closure doesn't need
Python, they can now opt-out:

```nix
julia.withPackages.override { pythonSupport = false; } [
"JuliaFormatter" ];
```

This is partially driven by what I discovered while trying to submit
https://github.com/numtide/treefmt-nix/pull/515.

Assisted-by: Claude Opus 4.8 via Claude Code
---
 pkgs/development/julia-modules/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
index 5cd490c543be..ef22243eecf9 100644
--- a/pkgs/development/julia-modules/default.nix
+++ b/pkgs/development/julia-modules/default.nix
@@ -27,6 +27,7 @@
   extraLibs ? [ ],
   juliaCpuTarget ? null,
   makeTransitiveDependenciesImportable ? false, # Used to support symbol indexing
+  pythonSupport ? true,
   makeWrapperArgs ? "",
   packageOverrides ? { },
   precompile ? true,
@@ -66,9 +67,10 @@ let
         makeWrapper ${julia}/bin/julia $out/bin/julia \
           --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath extraLibs}" \
           --set FONTCONFIG_FILE ${fontconfig.out}/etc/fonts/fonts.conf \
-          --set PYTHONHOME "${pythonToUse}" \
-          --prefix PYTHONPATH : "${pythonToUse}/${pythonToUse.sitePackages}" \
-          --set PYTHON ${pythonToUse}/bin/python $makeWrapperArgs \
+          ${lib.optionalString pythonSupport "--set PYTHONHOME ${pythonToUse}"} \
+          ${lib.optionalString pythonSupport "--prefix PYTHONPATH : ${pythonToUse}/${pythonToUse.sitePackages}"} \
+          ${lib.optionalString pythonSupport "--set PYTHON ${pythonToUse}/bin/python"} \
+          $makeWrapperArgs \
           --set JULIA_CONDAPKG_OFFLINE yes \
           --set JULIA_CONDAPKG_BACKEND Null \
           --set JULIA_PYTHONCALL_EXE "@PyCall"
