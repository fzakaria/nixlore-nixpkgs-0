From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] comfyui: compose python packageOverrides with the caller's
Date: Fri, 18 Sep 2026 18:49:29 +0000
Message-ID: <564687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564687
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`comfyui` builds its own python environment and pins torch's CUDA packages through `packageOverrides`. Because that override was passed as an attribute set, it *replaced* the caller's `packageOverrides` instead of composing with them, so anything passed in through `comfyui.override { python3 = ...; }` was silently dropped:
```console
$ nix eval --impure --expr '
let pkgs = import <nixpkgs> { };
    p1 = pkgs.python3.override { packageOverrides = f: p: { mySentinel = "caller"; }; };
    p2 = p1.override { packageOverrides = f: p: { packageSentinel = "package"; }; };
in { callerSurvives = p2.pkgs ? mySentinel; packageApplied = p2.pkgs ? packageSentinel; }'
{ callerSurvives = false; packageApplied = true; }
```
That left a global overlay on `python3Packages` as the only way to reach comfyui's torch, which drags every other torch consumer on the system along with it. With `lib.composeExtensions` both survive:
```
{ callerSurvives = true; packageApplied = true; }
```
The caller runs first and supplies the base package; the CUDA pin is applied on top of it. So substituting the prebuilt wheels now works, which is what motivated this — building torch from source for a single desktop GPU takes hours:
```nix
comfyui.override {
  python3 = python3.override {
    packageOverrides = _: p: {
      torch = p.torch-bin;
      torchvision = p.torchvision-bin;
      torchaudio = p.torchaudio-bin;
      # until #564686 lands, torch-bin needs its cuda-bindings aligned by hand
      cuda-bindings = p.cuda-bindings.override { cudaPackages = pkgs.cudaPackages_13; };
    };
  };
}
```
The pin also becomes an argument, so a user who needs comfyui's torch to match a system-wide one can align them rather than keep a second torch tree. It is spelled `torchCudaPackages` rather than `cudaPackages` because `callPackage` supplies any argument whose name is a top-level attribute, which would make a `cudaPackages ? cudaPackages_13` default dead code and quietly downgrade the pin to 12.9:
```console
$ nix eval --impure --expr '
let pkgs = import <nixpkgs> { };
    probe = { cudaPackages ? pkgs.cudaPackages_13 }: cudaPackages.cudaMajorMinorVersion;
in { viaCallPackage = pkgs.callPackage probe { }; defaultWouldBe = pkgs.cudaPackages_13.cudaMajorMinorVersion; }'
{ defaultWouldBe = "13.2"; viaCallPackage = "12.9"; }
```
The default is unchanged. The stock derivation is bit-identical before and after, and still substitutes from the binary cache rather than rebuilding:
```console
$ nix eval --impure --expr 'stock.drvPath == patched.drvPath'   # abbreviated
true
$ nix build ...   # the patched expression, no overrides
copying path '/nix/store/1ryi06dvqr75kvsxjsmsy6q7f770kc2m-comfyui-0.34.1' from 'https://cache.nixos.org'...
```
Closes #553299

I searched open and closed issues and pull requests for "comfyui packageOverrides composeExtensions" and "comfyui torch override cudaPackages" and found nothing.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

*Assisted-by: Claude Code (claude-opus-5), disclosed separately from the commit per the automation/AI policy. The evaluations and the build quoted above were run on my own machine and I have reviewed both the change and this summary.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564687
base-commit: fe4957ddfe655cf3122865f723dfa912f0af05bb
