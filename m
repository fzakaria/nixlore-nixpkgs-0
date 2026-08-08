From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildLakePackage: nix build => .c.o.export: Permission denied
Date: Sat, 08 Aug 2026 16:07:12 +0000
Message-ID: <550523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550523
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

nix build fails due to `lake build` tries to generate files in dependency folders, which are read only, in particular these files have suffix `.c.o.export`.





### Steps to reproduce

file flake.nix:
```nix
{
  description = "Lean 4 Example Project";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/5b684d4f291e9d093e0e7486d1c4d270e1a6c7eb";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = inputs @ { self, nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        packageName = "Minimal";
        pkgs = nixpkgs.legacyPackages.${system};
      in {
        packages.${packageName} = pkgs.leanPackages.buildLakePackage {
            pname = packageName;
            roots = ["Main"];
            version = "0.1.0";
            src = pkgs.lib.cleanSource ./.;             
            leanDeps = with pkgs.leanPackages; [ mathlib ];
            lakeHash = null; 
        };
        packages.default = self.packages.${system}.${packageName};
      });
}

```

file lakefile.toml:
```
name = "Minimal"
version = "0.1.0"
defaultTargets = ["minimal"]

[[require]]
name = "mathlib"

[[lean_exe]]
name = "minimal"
root = "Main"
```

file lake-manifest.json:
```
{"version":"1.2.0","packagesDir":".lake/packages","packages":[]}
```

file Main.lean:
```lean4
import Mathlib.Tactic

def main : IO Unit := do
  IO.println "Da★ze"
```

```
$ git init 
$ git add .
$ nix build
```

### Expected behaviour

I expect nix build to succeed. 

### Screenshots

_No response_

### Relevant log output

```console
nix build -L
warning: Git tree '/home/don/study/lean/llfp/nix/minimal' is dirty
warning: updating lock file "/home/don/study/lean/llfp/nix/minimal/flake.lock":
• Added input 'flake-utils':
    'github:numtide/flake-utils/11707dc2f618dd54ca8739b309ec4fc024de578b?narHash=sha256-l0KFg5HjrsfsO/JpG%2Br7fRrqm12kzFHyUHqHCVpMMbI%3D' (2024-11-13)
• Added input 'flake-utils/systems':
    'github:nix-systems/default/da67096a3b9bf56a91d16901293e51ba5b49a27e?narHash=sha256-Vy1rq5AaRuLzOxct8nz4T6wlgyUR7zLU309k9mBC768%3D' (2023-04-09)
• Added input 'nixpkgs':
    'github:NixOS/nixpkgs/5b684d4f291e9d093e0e7486d1c4d270e1a6c7eb?narHash=sha256-FCd/7JT6quNE2mDHHXcvaePa06IaRFAGPy%2BpSngvBOI%3D' (2026-08-07)
this derivation will be built:
  /nix/store/6d77f6c3xmyjlq88fiikr89mkqhjpphx-Minimal-0.1.0.drv
building '/nix/store/6d77f6c3xmyjlq88fiikr89mkqhjpphx-Minimal-0.1.0.drv'...
Minimal> structuredAttrs is enabled
Minimal> Running phase: unpackPhase
Minimal> unpacking source archive /nix/store/kprp66bb9j8si1bsa21mrzyj0y9liw1b-source
Minimal> source root is source
Minimal> Running phase: patchPhase
Minimal> Running phase: updateAutotoolsGnuConfigScriptsPhase
Minimal> Running phase: configurePhase
Minimal> buildLakePackage: LEAN_PATH=/nix/store/hfqyf7sf7pypjlrk28sva3f2vagr9cbn-lean4-mathlib-4.30.0/.lake/build/lib/lean:/nix/store/p322mr7pqd0fg00c84877c8l7im8q4jh-lean4-batteries-4.30.0-unstable-2026-05-26/.lake/build/lib/lean:/nix/store/308v704n2ryycp4c2b95v6q6dbv4nx7a-lean4-aesop-4.30.0/.lake/build/lib/lean:/nix/store/pic3am5m044ngsk9hlwkqk65aps1hall-lean4-Qq-4.30.0/.lake/build/lib/lean:/nix/store/r80pjlahw94bb5pgjhrrxpk3b18s30r1-lean4-proofwidgets-0.0.99/.lake/build/lib/lean:/nix/store/x41xnjlmjsi347v41gyq60p5sr7ns84l-lean4-plausible-4.30.0-unstable-2026-05-26/.lake/build/lib/lean:/nix/store/yay72dqyipzpbawq6k1mqbhbbn5n2cas-lean4-LeanSearchClient-4.12.0-unstable-2026-02-12/.lake/build/lib/lean:/nix/store/vy5hnkkl2m532xzimr0j4j6q29dfqm0z-lean4-importGraph-4.30.0-unstable-2026-05-26/.lake/build/lib/lean:/nix/store/larc2yydhx99c98wyfw8j3aqz3gi5f2n-lean4-cli-4.30.0/.lake/build/lib/lean
Minimal> Running phase: buildPhase
Minimal> buildLakePackage: building default targets
Minimal> ✖ [2941/5563] Building Mathlib.Lean.Linter:c.o (204ms)
Minimal> trace: .> /nix/store/l5qkpzsr4gxvksh45b3nhxbkyr5cviar-gcc-wrapper-15.3.0/bin/cc -c -o /nix/store/hfqyf7sf7pypjlrk28sva3f2vagr9cbn-lean4-mathlib-4.30.0/.lake/build/ir/Mathlib/Lean/Linter.c.o.export /nix/store/hfqyf7sf7pypjlrk28sva3f2vagr9cbn-lean4-mathlib-4.30.0/.lake/build/ir/Mathlib/Lean/Linter.c -I /nix/store/8j6r14x6ldbvjf1f7fb9hy35q3zic51f-lean4-4.30.0/include -fstack-clash-protection -fdata-sections -ffunction-sections -fPIC -fvisibility=hidden -Wno-unused-command-line-argument -O3 -DNDEBUG -DLEAN_EXPORTING
Minimal> info: stderr:
Minimal> Assembler messages:
Minimal> Fatal error: can't create /nix/store/hfqyf7sf7pypjlrk28sva3f2vagr9cbn-lean4-mathlib-4.30.0/.lake/build/ir/Mathlib/Lean/Linter.c.o.export: Permission denied
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.40, NixOS, 26.11 (Zokor), 26.11pre1043649.0954f7ee2f6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/i417qk4xv6v4azq4qaml0jx8wid7w7ki-nixos/nixos`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/550523
