From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: octave.withPackages: Failes to load depenties in the correct order
Date: Sat, 07 Mar 2026 18:22:50 +0000
Message-ID: <497661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497661
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I am trying to package `octave_tar` and `octave_zstd`.
`octave_zstd` has a dependency on `octave_tar`.
When I try an build an Octave environment with `octave_zstd`
```shell
nix shell --impure --expr 'with import ./. {}; octave.withPackages (p: with p;[ octave_zstd ])' --command octave --eval "pkg load octave_zstd; pkg test octave_zstd"
```
I get 
```
> error: package octave_tar is not installed
```
However, If I switch loading order in `computeRequiredOctavePackages` of the package and the dependency from:
```nix
      unique (packages ++ concatLists (catAttrs "requiredOctavePackages" packages));
```
to:
```nix
      unique (concatLists (catAttrs "requiredOctavePackages" packages) ++ packages);
```
Then the error is gone and `octave_zstd` loads without problems.

Is this a problem with the package or the way `buildOctavePackage` works?

```nix
{
  buildOctavePackage,
  lib,
  fetchFromGitHub,
}:

buildOctavePackage rec {
  pname = "octave_tar";
  version = "1.0.1";

  src = fetchFromGitHub {
    owner = "CNOCTAVE";
    repo = "octave_tar";
    tag = version;
    sha256 = "sha256-uUZnlLeCNUy2LTK+qg9jPQal5IbicKod0hnZ/g8wCyY=";
  };

  meta = {
    homepage = "https://gnu-octave.github.io/packages/octave_tar/";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ ];
    description = "The octave_tar package provides functions for pack and unpack about tar format.";
  };
}
```
```nix
{
  buildOctavePackage,
  lib,
  fetchFromGitHub,
  # Pkg deps
  zstd,
  # Octave deps
  octave_tar,
}:

buildOctavePackage rec {
  pname = "octave_zstd";
  version = "1.1.0";

  src = fetchFromGitHub {
    owner = "CNOCTAVE";
    repo = "octave_zstd";
    tag = version;
    sha256 = "sha256-h/3PXYZabCe+gpBRJLS2xnvKtZPI1MKtk0Xg7QaPK9E=";
  };

  buildInputs = [ zstd ];

  requiredOctavePackages = [ octave_tar ];

  postPatch = ''
    chmod +x src/configure
  '';

  meta = {
    homepage = "https://gnu-octave.github.io/packages/octave_zstd/";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ ];
    description = "The octave_zstd package provides functions for compress and decompress about ZSTD format.";
  };
}
```

### Steps to reproduce

Import the two octave packages and then try and build an Octave env with only `octave_zstd`.

### Expected behaviour

I expect the package to build and be tested by `pkg`

### Screenshots

_No response_

### Relevant log output

```console
❯ nix shell --impure --expr 'with import ./. {}; octave.withPackages (p: with p;[ octave_zstd ])' --command octave --eval "pkg load octave_zstd; pkg test octave_zstd"
created 6 symlinks in user environment
error: package octave_tar is not installed
error: called from
    load_packages at line 47 column 7
    pkg at line 712 column 7
    /nix/store/x3qpibkfz3xd7nqdfjjx38c7v2hr882r-octave-11.1.0-env/share/octave/octave_packages/octave_zstd-1.1.0/x86_64-pc-linux-gnu-api-v61/PKG_ADD at line 1 column 1
    doc_cache_create>gen_doc_cache_in_dir at line 146 column 5
    doc_cache_create at line 62 column 6
    install>generate_lookfor_cache at line 846 column 5
    install at line 241 column 7
    pkg at line 692 column 9
error: ignoring const execution_exception& while preparing to exit

❯ nix shell --impure --expr 'with import ./. {}; octave.withPackages (p: with p;[ octave_zstd ])' --command octave --eval "pkg load octave_zstd; pkg test octave_zstd"
Testing functions in package 'octave_zstd':

Integrated test scripts:
                                                                                  [ CPU    |  CLOCK ]

Fixed test scripts:

                                                        total time (CPU | CLOCK)  [   0.0s |    0.0s]
Summary:

  PASS                                0
  FAIL                                0

See the file /home/rasmus/Documents/localNixpkgs/nixpkgs/fntests.log for additional details.

2 (of 2) .m files have no tests.

Please help improve Octave by contributing tests for these files
(see the list in the file /home/rasmus/Documents/localNixpkgs/nixpkgs/fntests.log).
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 26.05 (Yarara), 26.05.20260121.88d3861`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/m6ji2a8jp7w4ck7vvrjh4grs4p3n7r26-source`

### Notify maintainers

@KarlJoad

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497661
