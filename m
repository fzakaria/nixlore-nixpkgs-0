From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: julia
Date: Thu, 09 Oct 2025 14:00:20 +0000
Message-ID: <450297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450297
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Try to build Julia from nixos-unstable, no additional config required:
```nix
nix-shell -p '(let unstable = fetchTarball { url = "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz"; }; in import unstable {}).julia'
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/309021789

### Relevant log output
```console
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: -j2 SHELL=/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash prefix=\$\(out\) USE_BINARYBUILDER=0 JULIA_CPU_TARGET=generic\;sandybridge\,-xsaveopt\,clone_all\;haswell\,-rdrnd\,base\(1\)\;x86-64-v4\,-rdrnd\,base\(1\)
Warning: git information unavailable; versioning information limited
Creating usr/etc/julia/startup.jl
Copying in usr/share/man/man1/julia.1
/build/julia-1.11.7/contrib/install.sh 755 /build/julia-1.11.7/contrib/julia-config.jl /build/julia-1.11.7/usr/share/julia/
Warning: git information unavailable; versioning information limited
CMake Error at CMakeLists.txt:7 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
make[1]: *** [/build/julia-1.11.7/deps/ittapi.mk:12: scratch/ittapi-0014aec56fea2f30c1374f40861e1bccdd53d0cb/build-configured] Error 1
make[1]: *** Waiting for unfinished jobs....
make: *** [Makefile:79: julia-deps] Error 2
```
### Additional context

Hydra failure was on 2025-10-07 09:40:19, last successful Hydra build on 2025-09-21. The last change to julia 1.11 was 2608a877889a9ecd653ad8539a997ea2f0143151 on 2025-09-16, hence I don't think this has been introduced by any change to Julia but rather transitively by a cmake update.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8, NixOS, 25.05 (Warbler), 25.05.810395.25e53aa156d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/multisn8/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/multisn8/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/multisn8/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/multisn8/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/x3wvfpzc8n9myx6ahjdrpn5kq9irm55m-lix-2.91.3/share`
 - channels(root): `"nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@NickCao @joshniemela @thomasjm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450297
