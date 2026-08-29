From: "ReubenJ" <ReubenJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: julia: GMP_jll fails to load on aarch64-darwin, fails to find libgmp
Date: Sat, 29 Aug 2026 15:12:48 +0000
Message-ID: <557722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557722
X-GitHub-Login: ReubenJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The `GMP_jll` package fails to load on the `julia` derivation provided in `nixpkgs`. Specifically, `using GMP_jll` causes the error provided in the log output. The error occurs on Mac [and not NixOS](https://github.com/NixOS/nixpkgs/issues/557722#issuecomment-5463215679); this appears to be Mac-specific.

### Steps to reproduce

On Mac:

`nix run nixpkgs#julia -- --project=@temp --startup-file=no -e 'using Pkg; Pkg.add("GMP_jll"); using GMP_jll'`

### Expected behaviour

Would expect the above command to exit without failure.

### Screenshots

_No response_

### Relevant log output
```console
Resolving package versions...
    Updating `/private/tmp/jl_d8fk9g/Project.toml`
  [781609d7] + GMP_jll v6.3.0+2
    Updating `/private/tmp/jl_d8fk9g/Manifest.toml`
  [56f22d72] + Artifacts v1.11.0
  [8f399da3] + Libdl v1.11.0
  [781609d7] + GMP_jll v6.3.0+2
ERROR: InitError: could not load library "@rpath/libgmpxx.4.dylib"
dlopen(@rpath/libgmpxx.4.dylib, 0x0001): Library not loaded: /nix/var/nix/builds/nix-63613-2582479770/julia-1.12.7/usr/lib/libgmp.10.dylib
  Referenced from: <2FC93EAF-38DE-355D-B463-278E4A522F93> /nix/store/yvz4iai8vxrd7hcsv8mz2901hgfn1hjp-julia-1.12.7/lib/julia/libgmpxx.4.dylib
  Reason: tried: '/nix/var/nix/builds/nix-63613-2582479770/julia-1.12.7/usr/lib/libgmp.10.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/var/nix/builds/nix-63613-2582479770/julia-1.12.7/usr/lib/libgmp.10.dylib' (no such file), '/nix/var/nix/builds/nix-63613-2582479770/julia-1.12.7/usr/lib/libgmp.10.dylib' (no such file)
Stacktrace:
  [1] #dlopen#3
    @ ./libdl.jl:120 [inlined]
  [2] dlopen (repeats 2 times)
    @ ./libdl.jl:119 [inlined]
  [3] __init__()
    @ GMP_jll /nix/store/yvz4iai8vxrd7hcsv8mz2901hgfn1hjp-julia-1.12.7/share/julia/stdlib/v1.12/GMP_jll/src/GMP_jll.jl:35
  [4] run_module_init(mod::Module, i::Int64)
    @ Base ./loading.jl:1445
  [5] register_restored_modules(sv::Core.SimpleVector, pkg::Base.PkgId, path::String)
    @ Base ./loading.jl:1433
  [6] _include_from_serialized(pkg::Base.PkgId, path::String, ocachepath::String, depmods::Vector{Any}; register::Bool)
    @ Base ./loading.jl:1321
  [7] _include_from_serialized
    @ ./loading.jl:1276 [inlined]
  [8] _require_search_from_serialized(pkg::Base.PkgId, sourcepath::String, build_id::UInt128, stalecheck::Bool; reasons::Dict{String, Int64}, DEPOT_PATH::Vector{String})
    @ Base ./loading.jl:2182
  [9] _require_search_from_serialized
    @ ./loading.jl:2076 [inlined]
 [10] __require_prelocked(pkg::Base.PkgId, env::String)
    @ Base ./loading.jl:2695
 [11] _require_prelocked(uuidkey::Base.PkgId, env::String)
    @ Base ./loading.jl:2560
 [12] macro expansion
    @ ./loading.jl:2488 [inlined]
 [13] macro expansion
    @ ./lock.jl:376 [inlined]
 [14] __require(into::Module, mod::Symbol)
    @ Base ./loading.jl:2453
 [15] require(into::Module, mod::Symbol)
    @ Base ./loading.jl:2429
 [16] eval(m::Module, e::Any)
    @ Core ./boot.jl:489
 [17] exec_options(opts::Base.JLOptions)
    @ Base ./client.jl:283
 [18] _start()
    @ Base ./client.jl:550
during initialization of module GMP_jll
```
### Additional context

Note that the error does not occur on the `julia-bin` derivation, i.e., the following exits without erroring:

`nix run nixpkgs#julia-bin -- --project=@temp --startup-file=no -e 'using Pkg; Pkg.add("GMP_jll"); using GMP_jll'`

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.9`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/q3f93ffmyiwswycpwk9gs39lvm1c6qq2-nixpkgs/nixpkgs`

### Notify maintainers

@NickCao @joshniemela @thomasjm @taranarmo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557722
