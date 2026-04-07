From: "RaphaelTarita" <RaphaelTarita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpi: doesn't provide mpicc / mpic++ / ... executables, FindMPI.cmake not working
Date: Tue, 07 Apr 2026 17:36:54 +0000
Message-ID: <507669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507669
X-GitHub-Login: RaphaelTarita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I installed the `mpi` package as a system package but the only executables available are `mpirun`,  `mpiexec` (symlinked to `mpirun`) and `oshrun` (symlinked to `mpirun`). During research I came across #376951, which shows additional executables like `mpicc` and `mpic++`. It seems that FindMPI.cmake is also not working, which might be related.

I don't know what the status of #274871 is, as it is stale and 2 years older than #376951 where the compiler executables were already available.

### Steps to reproduce

Option 1: Install `mpi` (e.g. as a system package):

```nix
environment.systemPackages = [ pkgs.mpi ]
```

And then try to run `mpicc` -> command not found, but `mpirun --version` gives me 

```
mpirun (Open MPI) 5.0.10

Report bugs to https://www.open-mpi.org/community/help/
```

Option 2: As suggested in #376951, I ran:

```bash
nix build github:nixos/nixpkgs/nixos-unstable#mpi
```

and `result/bin` only contains `mpirun`, `mpiexec` and `oshrun`, while it appears that it previously contained more executables (see #376951).

### Expected behaviour

I would expect the compiler executables, especially `mpicc` and `mpic++` / `mpicxx`, to be made available with this package, as this is suggested by the documentation: https://search.nixos.org/packages?channel=unstable&query=openmpi&show=mpi (see "Programs provided"). Also, based on #376951 it seems like this was at some point already the case. If this is intentional, I have not found any source claiming so or explaining the rationale. Also I'd expect the FindMPI.cmake mechanism to work, but I haven't done much diagnostics on that front as the executables are missing in the first place. Also, I don't know how #274871 plays into the current state of FindMPI.cmake support.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.20, NixOS, 26.05 (Yarara), 26.05pre972949.6201e203d095`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/zx6yrbm889frfnnb583vhh5zm2bccial-nixos/nixos`

### Notify maintainers

@markuskowa 
@doronbehar 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/507669
