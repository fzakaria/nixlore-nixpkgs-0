From: "gpayer" <gpayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lucenepp
Date: Fri, 10 Oct 2025 07:51:32 +0000
Message-ID: <450598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450598
X-GitHub-Login: gpayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- `nix registry add nixpkgs-unstable github:nixos/nixpkgs/nixos-unstable`
- `nix build "nixpkgs-unstable#lucenepp"`

### Can Hydra reproduce this build failure?

~Hydra doesn’t try to build the package.~

Scheduled to be built

### Link to Hydra build job

https://hydra.nixos.org/build/309637012

### Relevant log output
```console
error: builder for '/nix/store/85947fxrsn8alna60sknx8wx5i0xk34c-lucene++-3.0.9.drv' failed with exit code 1;
       last 25 log lines:
       > -- The C compiler identification is GNU 14.3.0
       > -- The CXX compiler identification is GNU 14.3.0
       > -- Detecting C compiler ABI info
       > -- Detecting C compiler ABI info - done
       > -- Check for working C compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/gcc - skipped
       > -- Detecting C compile features
       > -- Detecting C compile features - done
       > -- Detecting CXX compiler ABI info
       > -- Detecting CXX compiler ABI info - done
       > -- Check for working CXX compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ - skipped
       > -- Detecting CXX compile features
       > -- Detecting CXX compile features - done
       > CMake Error at cmake/cotire.cmake:40 (cmake_minimum_required):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       > Call Stack (most recent call first):
       >   CMakeLists.txt:36 (include)
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/85947fxrsn8alna60sknx8wx5i0xk34c-lucene++-3.0.9.drv'.
```
### Additional context

~Hydra might even build this package, but the search function returns an Internal Server Error, so I can't check.
For some reason searching for `poedit` works, which has `lucenepp` as a dependency and also does not build because of that. So here is the `poedit` build job: https://hydra.nixos.org/build/309919642~

Edit: found the build job.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.50, NixOS, 25.05 (Warbler), 25.05.20251006.20c4598`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gmessow/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/gmessow/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/gmessow/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/gmessow/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/gmessow/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/yyhx45ml97b105bl193idgxrvv1q5ak9-lix-2.93.2/share`
 - nixpkgs: `/nix/store/d7s7pkgp0shkac0qwf2f9w956fi6rh1i-source`
```
### Notify maintainers

@wineee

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450598
