From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: julia: withPackages fails with "no method matching update_package_add"
Date: Mon, 03 Nov 2025 17:51:10 +0000
Message-ID: <458171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458171
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

```nix
julia.withPackages [ "Plots" "Revise" ];
```
results in
```
Resolving Julia packages with the following inputs
Julia: /nix/store/6nrb2vr69gixrvlk0dj7m6p8qq08y8vv-julia-1.12.1
Registry: /nix/store/f1yp606z6h176kg1a6xyv9j5ccqh20hw-source
     Copying registry from `/nix/store/f1yp606z6h176kg1a6xyv9j5ccqh20hw-source`
      Copied registry `General` to `~/.julia/registries/General`
Resolving packages: Plots Revise
Package overrides: 
Dict{String, String}()
ERROR: MethodError: no method matching update_package_add(::Context, ::PackageSpec, ::Nothing, ::Nothing, ::Nothing, ::Bool)
The function `update_package_add` exists, but no method is defined for this combination of argument types.

Closest candidates are:
  update_package_add(::Context, ::PackageSpec, ::Nothing, ::Bool)
   @ Pkg /nix/store/6nrb2vr69gixrvlk0dj7m6p8qq08y8vv-julia-1.12.1/share/julia/stdlib/v1.12/Pkg/src/Operations.jl:1526
  update_package_add(::Context, ::PackageSpec, ::Pkg.Types.PackageEntry, ::Bool)
   @ Pkg /nix/store/6nrb2vr69gixrvlk0dj7m6p8qq08y8vv-julia-1.12.1/share/julia/stdlib/v1.12/Pkg/src/Operations.jl:1527

Stacktrace:
 [1] top-level scope
   @ none:60
 [2] eval(m::Module, e::Any)
   @ Core ./boot.jl:489
 [3] exec_options(opts::Base.JLOptions)
   @ Base ./client.jl:283
 [4] _start()
   @ Base ./client.jl:550
```

### Steps to reproduce

```nix
julia.withPackages [ "Plots" "Revise" ];
```

### Expected behaviour

No error is produced.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context


From my investigation it seems that [this condition](https://github.com/NixOS/nixpkgs/blob/2fb006b87f04c4d3bdf08cfdbc7fab9c13d94a15/pkgs/development/julia-modules/resolve_packages.jl#L39) should use `==` operator instead of `>=`.

Compare the relevant code in Pkg.jl [1.11](https://github.com/JuliaLang/Pkg.jl/blob/5b3ff389aa74714cd28e7add2732b097a01ce764/src/Operations.jl#L1282) and [1.12](https://github.com/JuliaLang/Pkg.jl/blob/f571edda902c848382517503665fea6aa275ceb9/src/Operations.jl#L1526).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.05 (Warbler), 25.05.20251027.daf6dc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/l6dvcwx15645vi6dj9i8b3h7w4dzai0p-source`

### Notify maintainers

@raskin @nickcao @wegank @thomasjm

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458171
