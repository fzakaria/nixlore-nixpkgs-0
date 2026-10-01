From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/modules: do not attempt to show def-value in `_module.check` error
Date: Thu, 01 Oct 2026 23:36:47 +0000
Message-ID: <569232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569232
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After investigating a submodule & external fixpoint issue that @MrQubo [raised on matrix](https://matrix.to/#/!wfudwzqQUiJYJnqfSY:nixos.org/$OqUm_bzSObiBDZyuAN-ste58BWc-4ux8FyFiOmG8B-0?via=nixos.org&via=matrix.org&via=nixos.dev), I started to doubt that attempting to `showDefs` for undeclared option errors was even worth it.

When the undeclared options are in a submodule, and the defined value references the submodule-option's final value, we run into infinite-recursion because the submodule-option's final value _is_ the error we're still in the process of building.

Their example:
```nix
let
  lib = import <nixpkgs/lib>;
in
lib.evalModules {
  modules = [
    ({ config, ... }: {
      _file = "test-module";

      options.module = lib.mkOption {
        type = lib.types.submodule [
          {
            options.foo = lib.mkOption {
              type = lib.types.str;
              default = "foo";
            };
          }
        ];
      };

      # error: infinite recursion encountered
      # Tries to use `config.module` fixpoint, which is the result of the submodule's evalModules.
      # That includes the submodule's `_module.check` assertions, so causes inf-rec.
      config.module.doesnt_exist = config.module.foo;
    })
  ];
}
```
Produces:
```console
$ nix-instantiate --eval test.nix -A config.module
error:
       … while evaluating the attribute 'value'
         at /nix/store/b8xf6hsi4wfakzvn6lsi040bh9n8djcc-source/lib/modules.nix:1181:7:
         1180|     // {
         1181|       value = addErrorContext "while evaluating the option `${showOption loc}':" (
             |       ^
         1182|         # Apply the 'apply' function to the merged value. This allows options to

       … while evaluating the option `module':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/b8xf6hsi4wfakzvn6lsi040bh9n8djcc-source/lib/modules.nix:1276:5:
         1275|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1276|     mergedValue =
             |     ^
         1277|       if isDefined then

       … while evaluating the error message for definitions for `module.doesnt_exist', which is an option that does not exist

       … while evaluating a definition from `test-module'

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at /nix/store/b8xf6hsi4wfakzvn6lsi040bh9n8djcc-source/lib/modules.nix:1181:7:
         1180|     // {
         1181|       value = addErrorContext "while evaluating the option `${showOption loc}':" (
             |       ^
         1182|         # Apply the 'apply' function to the merged value. This allows options to
```
We _kinda_ already handle such edge-cases, by wrapping `showDefs` with helpful `addErrorContext`. However, that error context can be buried in stack traces, and ignored by users who typically focus on the _final_ error; in this case a scary looking **Infinite recursion**. In the above example, the _relevant_ error context ends up roughly halfway through the stacktrace.

For undeclared options, the defined value is not _critically_ relevant; the definition location is more important. Further, it seems like unhandled errors are more likely for undeclared option definitions, due to quirky fixpoint recursions like above.

This PR adds test cases covering errors in undeclared option definitions, a simple `abort` definition and an inf-rec based on the original reproducer. Then the PR fixes the issue in the next commit, by removing use of `showDefs` from the `_module.check` undeclared-option error message.

---

Gemini was used to help generate test fixtures based on the original reproducer, update existing test cases for the new error message wording, and to review my proposed fix. All code that was not manually written _was_ manually reviewed.

---

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
    - `./lib/tests/modules.sh`
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569232
base-commit: 41a5f2d024c835b961344e9251113613492170cf
