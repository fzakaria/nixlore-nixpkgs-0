From: "sh4k095" <sh4k095@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pymatgen
Date: Tue, 22 Jul 2025 08:19:17 +0000
Message-ID: <427385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427385
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

On a NixOS system, include either:

```
environment.systemPackages = with pkgs; [
    python313Packages.pymatgen
]
```
Or:
```
environment.systemPackages = with pkgs; [
    python312Packages.pymatgen
]
```
(the two versions are the result of the ["pymatgen" query in Nixpkgs search](https://search.nixos.org/packages?channel=25.05&from=0&size=50&sort=relevance&type=packages&query=pymatgen)).

- If installing `python313Packages.pymatgen`:
```
error: pymatgen-2025.6.14 not supported for interpreter python3.13
```
- If installing `python312Packages.pymatgen`:
```
error: Python version mismatch in 'python3.12-torch-2.7.1':

       The Python derivation 'python3.12-torch-2.7.1' depends on a Python derivation
       named 'python3.13-triton-3.2.0', but the two derivations use different versions
       of Python:

            'python3.12-torch-2.7.1' uses /nix/store/gclk0nvp36gdc05v16ham4f86la5wnwi-python3-3.12.11
           'python3.13-triton-3.2.0' uses /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5

       Possible solutions:

         * If 'python3.13-triton-3.2.0' is a Python library, change the reference to 'python3.13-triton-3.2.0'
           in the buildInputs of 'python3.12-torch-2.7.1' to use a 'python3.13-triton-3.2.0' built from the same
           version of Python

         * If 'python3.13-triton-3.2.0' is used as a tool during the build, move the reference to
           'python3.13-triton-3.2.0' in 'python3.12-torch-2.7.1' from buildInputs to nativeBuildInputs

         * If 'python3.13-triton-3.2.0' provides executables that are called at run time, pass its
           bin path to makeWrapperArgs:

               makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ triton ] }" ];
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/303207387

### Relevant log output

```console
See above ("Steps to reproduce")
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.11 (Xantusia), 25.11.20250719.c87b95e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/182c2qj20sfspzxcshd6p051qdx3mx5j-source`

### Notify maintainers

@PsyanticY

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427385
