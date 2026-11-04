From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vital 1.5.5 crashes at startup with Patchelf 0.19.2; rebuilding with 0.19.3 fixes it
Date: Wed, 04 Nov 2026 16:13:06 +0000
Message-ID: <583219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583219
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The packaged Vital 1.5.5 standalone application crashes immediately on startup with SIGSEGV inside `ld-linux-x86-64.so.2`.

The crash occurs before shared libraries are loaded. A GDB backtrace shows the failure in the dynamic loader startup path (`_dl_main`, `_dl_sysdep_start`, `_dl_start`, `_start`).

The issue reproduces when launching both the `bin/Vital` wrapper and the actual `bin/.Vital-wrapped` executable directly.

I rebuilt the same Vital 1.5.5 package using Patchelf 0.19.3 instead of 0.19.2.

Results:

- Patchelf 0.19.2: Vital crashes with SIGSEGV.
- Patchelf 0.19.3: Vital starts successfully.

The control build using Patchelf 0.19.2 also crashes when launching `bin/.Vital-wrapped` directly.

The rebuild with Patchelf 0.19.3 was performed using an overlay that overrides the Patchelf derivation and adds it to `PATH` during `preFixup`.

### Environment

- NixOS
- Vital 1.5.5
- Original Patchelf: 0.19.2
- Working Patchelf: 0.19.3
- glibc 2.44


### Steps to reproduce

I rebuilt the same Vital 1.5.5 package using Patchelf 0.19.3 instead of 0.19.2.

Results:

- Patchelf 0.19.2: Vital crashes with SIGSEGV.
- Patchelf 0.19.3: Vital starts successfully.

The control build using Patchelf 0.19.2 also crashes when launching `bin/.Vital-wrapped` directly.

The rebuild with Patchelf 0.19.3 was performed using an overlay that overrides the Patchelf derivation and adds it to `PATH` during `preFixup`.

### Minimal reproducer

```nix
let
  pkgs = import ./default.nix {
    overlays = [
      (final: prev: {
        # Build patchelf 0.19.3 from its upstream release.
        patchelf_0193 = prev.patchelf.overrideAttrs (old: {
          version = "0.19.3";
          src = final.fetchurl {
            url = "https://github.com/NixOS/patchelf/releases/download/0.19.3/patchelf-0.19.3.tar.bz2";
            hash = "sha256-INviPp28StdpB4qGetACwEKXoGn/k8lftyJC3VXU3W8=";
          };
        });

        # Make Vital use that patchelf during its fixup phase.
        vital = prev.vital.overrideAttrs (old: {
          preFixup = (old.preFixup or "") + ''
            export PATH="${final.patchelf_0193}/bin:$PATH"
            echo "Vital fixup patchelf version:"
            patchelf --version
          '';
        });
      })
    ];
  };
in
  pkgs.vital
```

### Expected behaviour

Vital should start normally when installed from Nixpkgs.

### Screenshots

_No response_

### Relevant log output

```console
'/nix/store/f8bbiv7hrwycsjlmc36k…' terminated by signal SIGSEGV (Address boundary error)
```

### Additional context

This appears to be related to an ELF modification performed by Patchelf 0.19.2. I have not yet isolated the exact ELF change responsible.

Rebuilding with Patchelf 0.19.3 resolves the issue.

Could the Vital package be tested with Patchelf 0.19.3, or could this be investigated as a possible Patchelf regression?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.11 (Zokor), 26.11pre1106360.0bb2eedc20e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/l72bg4jqvh66gf1xljgnnr7sndar86i1-nixos/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583219
