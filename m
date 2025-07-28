From: "ptrca" <ptrca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ida-free on OpenSUSE 15.5
Date: Mon, 28 Jul 2025 00:54:00 +0000
Message-ID: <428958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428958
X-GitHub-Login: ptrca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

After adding your ida-free.run file, type 
```console
$ nix-store --add-fixed sha256 ida-free-pc_91_x64linux.run
$ nix-shell -p ida-free
```
https://github.com/NixOS/nixpkgs/blob/3ff0e34b1383648053bba8ed03f201d3466f90c9/pkgs/by-name/id/ida-free/package.nix#L95

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
➤ nix-shell -p ida-free
this derivation will be built:
  /nix/store/az69alxlw4hbhwajiismb39cx2ih43xl-ida-free-9.1.drv
building '/nix/store/az69alxlw4hbhwajiismb39cx2ih43xl-ida-free-9.1.drv'...
Running phase: qtPreHook
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
/nix/store/a13rl87yjhzqrbkc4gb0mrwz2mfkivcf-stdenv-linux/setup: line 1783:  7148 Segmentation fault      (core dumped) $(cat $NIX_CC/nix-support/dynamic-linker) $src --mode unattended --prefix $IDADIR
error: Cannot build '/nix/store/az69alxlw4hbhwajiismb39cx2ih43xl-ida-free-9.1.drv'.
       Reason: builder failed with exit code 139.
       Output paths:
         /nix/store/1rnd59ny52dq7lcvjfq854njaz3ydw43-ida-free-9.1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.21-150500.55.65-default, openSUSE Leap, 15.5, nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31pre20250712_b1245123`
 - nixpkgs: `/nix/store/v201kj1m7cy6czzbvb3gy708w1c0ss48-nixpkgs/nixpkgs`



### Notify maintainers

@msanft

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
GitHub: https://github.com/NixOS/nixpkgs/issues/428958
