From: "AhuracMusic" <AhuracMusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: catimg
Date: Wed, 08 Oct 2025 07:33:42 +0000
Message-ID: <449801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449801
X-GitHub-Login: AhuracMusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Happened on a NixOS system and on a NixOS WSL. `catimg` is included in my packages from Home Manager this way :
```nix
{ pkgs, ... }: {
  home.packages = [ pkgs.catimg ];
}
```
Hydra seems to fail to build for `x86_64-darwin` too.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308962255

### Relevant log output
```console
$ nixos-rebuild build --flake "$my_flake"
building the system configuration...
evaluation warning: ahurac profile: stylix: qt: `config.stylix.targets.qt.platform` other than 'qtct' are currently unsupported: kde. Support may be added in the future.
error: builder for '/nix/store/2nqyp3bf40vbn16v0q4lwa6ks2kvszzk-catimg-2.7.0.drv' failed with exit code 1;
       last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/76qnnn8zfrp80147nxipqk1jp78pak4i-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/hjpv5dhp9766hg4xa8f00z36vccxby20-catimg-2.7.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/hjpv5dhp9766hg4xa8f00z36vccxby20-catimg-2.7.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/hjpv5dhp9766hg4xa8f00z36vccxby20-catimg-2.7.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/hjpv5dhp9766hg4xa8f00z36vccxby20-catimg-2.7.0/share/doc/catimg -DCMAKE_INSTALL_INFODIR=/nix/store/hjpv5dhp9766hg4xa8f00z36vccxby20-catimg-2.7.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/hjpv5dhp9766hg4xa8f00z36vccxby20-catimg-2.7.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/hjpv5dhp9766hg4xa8f00z36vccxby20-catimg-2.7.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/hjpv5dhp9766hg4xa8f00z36vccxby20-catimg-2.7.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/hjpv5dhp9766hg4xa8f00z36vccxby20-catimg-2.7.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/hjpv5dhp9766hg4xa8f00z36vccxby20-catimg-2.7.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/hjpv5dhp9766hg4xa8f00z36vccxby20-catimg-2.7.0
       > CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/2nqyp3bf40vbn16v0q4lwa6ks2kvszzk-catimg-2.7.0.drv
error: 1 dependencies of derivation '/nix/store/mj1qk7qdkscjr2nz539pczhpwh20g1y6-catimg-2.7.0-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mj6qg0k5djd09g0mylyck1k4mq68035b-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xb5916kh1qz3d5akg3l2w6qs4p0p3f5w-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mvd5f16z57vwy78zv0mvraxzgkcbl6b6-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/21zbk1j1c2s36f0p0s5pvnbnr564ica2-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v3jvnjb4gc82i7dhpvzmljdpsqrldyqy-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/49zjp2g7vzcg7mxxkqwplcx19iwx3jr6-nixos-system-ahrc-pc-25.11.20251007.c9b6fb7.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."ahrc-pc".config.system.build.toplevel'' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9-zen1, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@ryantm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449801
