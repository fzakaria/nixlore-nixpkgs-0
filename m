From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: aseprite on staging-next
Date: Sun, 28 Dec 2025 00:24:18 +0000
Message-ID: <474677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474677
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

git checkout staging-next
```
❯ nix build .#aseprite --impure 
error: builder for '/nix/store/jdgq3z1h7kvmg2h468fwfb7a3bxppz8d-skia-aseprite-m102-861e4743af.drv' failed with exit code 1;
       last 25 log lines:
       > In file included from ../src/sksl/SkSLInliner.h:13:
       > ../src/sksl/SkSLProgramSettings.h:104:52: error: incomplete type 'SkSL::ProgramKind' named in nested name specifier
       >   104 |                (IsRuntimeEffect(fKind) || fKind == ProgramKind::kGeneric);
       >       |                                                    ^~~~~~~~~~~~~
       > ../src/sksl/SkSLProgramSettings.h:108:25: error: incomplete type 'SkSL::ProgramKind' named in nested name specifier
       >   108 |         return (kind == ProgramKind::kRuntimeColorFilter ||
       >       |                         ^~~~~~~~~~~~~
       > ../src/sksl/SkSLProgramSettings.h:109:25: error: incomplete type 'SkSL::ProgramKind' named in nested name specifier
       >   109 |                 kind == ProgramKind::kRuntimeShader ||
       >       |                         ^~~~~~~~~~~~~
       > ../src/sksl/SkSLProgramSettings.h:110:25: error: incomplete type 'SkSL::ProgramKind' named in nested name specifier
       >   110 |                 kind == ProgramKind::kRuntimeBlender ||
       >       |                         ^~~~~~~~~~~~~
       > ../src/sksl/SkSLProgramSettings.h:111:25: error: incomplete type 'SkSL::ProgramKind' named in nested name specifier
       >   111 |                 kind == ProgramKind::kCustomMeshVertex ||
       >       |                         ^~~~~~~~~~~~~
       > ../src/sksl/SkSLProgramSettings.h:112:25: error: incomplete type 'SkSL::ProgramKind' named in nested name specifier
       >   112 |                 kind == ProgramKind::kCustomMeshFragment);
       >       |                         ^~~~~~~~~~~~~
       > ../src/sksl/transform/SkSLBuiltinVariableScanner.cpp:105:24: error: incomplete type 'SkSL::ProgramKind' named in nested name specifier
       >   105 |     if (programKind == ProgramKind::kFragment) {
       >       |                        ^~~~~~~~~~~~~
       > 9 errors generated.
       > [838/1015] compile ../src/sksl/codegen/SkSLVMCodeGenerator.cppCode.cpp
       > ninja: build stopped: subcommand failed.
       For full logs, run:
               nix log /nix/store/jdgq3z1h7kvmg2h468fwfb7a3bxppz8d-skia-aseprite-m102-861e4743af.drv
error: 1 dependencies of derivation '/nix/store/72wfljwv4msfpzpnhf8k92dh7pki9hz3-aseprite-1.3.13.drv' failed to build

```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
6 warnings generated.
^M[768/1015] compile ../src/sksl/dsl/DSLVar.cpp^M[769/1015] compile ../src/effects/imagefilters/SkMorphologyImageFilter.cpp^M[769/1015] compile ../src/sksl/dsl/priv/DSLFPs.cpp^M[770/1015] compile ../src/sksl/>
FAILED: [code=1] obj/src/sksl/transform/libskia.SkSLBuiltinVariableScanner.o 
c++ -MD -MF obj/src/sksl/transform/libskia.SkSLBuiltinVariableScanner.o.d -DSK_HAS_ANDROID_CODEC -DNDEBUG -DSK_R32_SHIFT=16 -DSK_ENABLE_SKSL -DSK_GAMMA_APPLY_TO_A8 -DSKIA_IMPLEMENTATION=1 -DSK_GL -DSK_SUPPORT>
In file included from ../src/sksl/transform/SkSLBuiltinVariableScanner.cpp:8:
../src/sksl/transform/SkSLTransform.h:21:26: error: unknown type name 'int8_t'
   21 | enum class ProgramKind : int8_t;
      |                          ^
In file included from ../src/sksl/transform/SkSLBuiltinVariableScanner.cpp:12:
../include/private/SkSLProgramKind.h:18:12: error: enumeration redeclared with different underlying type 'int8_t' (aka 'signed char') (was 'int')
   18 | enum class ProgramKind : int8_t {
      |            ^
../src/sksl/transform/SkSLTransform.h:21:12: note: previous declaration is here
   21 | enum class ProgramKind : int8_t;
      |            ^
In file included from ../src/sksl/transform/SkSLBuiltinVariableScanner.cpp:15:
In file included from ../src/sksl/SkSLCompiler.h:18:
In file included from ../src/sksl/SkSLInliner.h:13:
../src/sksl/SkSLProgramSettings.h:104:52: error: incomplete type 'SkSL::ProgramKind' named in nested name specifier
  104 |                (IsRuntimeEffect(fKind) || fKind == ProgramKind::kGeneric);
      |                                                    ^~~~~~~~~~~~~
../src/sksl/SkSLProgramSettings.h:108:25: error: incomplete type 'SkSL::ProgramKind' named in nested name specifier
  108 |         return (kind == ProgramKind::kRuntimeColorFilter ||
      |                         ^~~~~~~~~~~~~
../src/sksl/SkSLProgramSettings.h:109:25: error: incomplete type 'SkSL::ProgramKind' named in nested name specifier
  109 |                 kind == ProgramKind::kRuntimeShader ||
      |                         ^~~~~~~~~~~~~
../src/sksl/SkSLProgramSettings.h:110:25: error: incomplete type 'SkSL::ProgramKind' named in nested name specifier
  110 |                 kind == ProgramKind::kRuntimeBlender ||
      |                         ^~~~~~~~~~~~~
../src/sksl/SkSLProgramSettings.h:111:25: error: incomplete type 'SkSL::ProgramKind' named in nested name specifier
  111 |                 kind == ProgramKind::kCustomMeshVertex ||
      |                         ^~~~~~~~~~~~~
../src/sksl/SkSLProgramSettings.h:112:25: error: incomplete type 'SkSL::ProgramKind' named in nested name specifier
  112 |                 kind == ProgramKind::kCustomMeshFragment);
      |                         ^~~~~~~~~~~~~
../src/sksl/transform/SkSLBuiltinVariableScanner.cpp:105:24: error: incomplete type 'SkSL::ProgramKind' named in nested name specifier
  105 |     if (programKind == ProgramKind::kFragment) {
      |                        ^~~~~~~~~~~~~
9 errors generated.
```

### Additional context

_No response_

### System metadata


 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-cachyos, NixOS, 26.05 (Yarara), 26.05.20251225.3e2499d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/nix/store/2j1wynk9lw4hn6jzxrbs7irjzwnj96id-plasma-workspace-6.5.4/etc/xdg/nix/nix.conf:/nix/store/ajw102q1y1n33ild2fghww5ix8cib67p-kglobalacceld-6.5.4/etc/xdg/nix/nix.conf:/nix/store/avfxjcahrbsnyzvkcwd63ln94n8961ja-baloo-6.21.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/2j1wynk9lw4hn6jzxrbs7irjzwnj96id-plasma-workspace-6.5.4/etc/xdg/nix/nix.conf:/nix/store/ajw102q1y1n33ild2fghww5ix8cib67p-kglobalacceld-6.5.4/etc/xdg/nix/nix.conf:/nix/store/avfxjcahrbsnyzvkcwd63ln94n8961ja-baloo-6.21.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/v7pv2dz1rwcjzb7cp6xhhp75520n1kjr-lix-2.94.0/share`
 - nixpkgs: `/nix/store/0lc6kbmhkqk8vmgflpn2n1d1qb3vl2f5-source`


### Notify maintainers

@orivej



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/474677
