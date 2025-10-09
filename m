From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libnitrokey
Date: Thu, 09 Oct 2025 16:10:52 +0000
Message-ID: <450352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450352
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Run:
```nix
nix-shell -p '(let unstable = fetchTarball { url = "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz"; }; in import unstable {}).libnitrokey'
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/307984140

### Relevant log output
```console
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/52k41brphl7i54y36y05r2pbdfc679qa-libnitrokey-3.8/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/52k41brphl7i54y36y05r2pbdfc679qa-libnitrokey-3.8/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/52k41brphl7i54y36y05r2pbdfc679qa-libnitrokey-3.8/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/52k41brphl7i54y36y05r2pbdfc679qa-libnitrokey-3.8/share/doc/libnitrokey -DCMAKE_INSTALL_INFODIR=/nix/store/52k41brphl7i54y36y05r2pbdfc679qa-libnitrokey-3.8/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/52k41brphl7i54y36y05r2pbdfc679qa-libnitrokey-3.8/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/52k41brphl7i54y36y05r2pbdfc679qa-libnitrokey-3.8/include -DCMAKE_INSTALL_SBINDIR=/nix/store/52k41brphl7i54y36y05r2pbdfc679qa-libnitrokey-3.8/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/52k41brphl7i54y36y05r2pbdfc679qa-libnitrokey-3.8/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/52k41brphl7i54y36y05r2pbdfc679qa-libnitrokey-3.8/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/52k41brphl7i54y36y05r2pbdfc679qa-libnitrokey-3.8 -DADD_GIT_INFO=OFF -DCMAKE_INSTALL_UDEVRULESDIR=etc/udev/rules.d
CMake Error at CMakeLists.txt:6 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
```
### Additional context

Probably due to CMake upgrade -- this issue should be tracked in https://github.com/NixOS/nixpkgs/issues/445447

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

@panicgh @RaitoBezarius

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450352
