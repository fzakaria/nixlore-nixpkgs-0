From: "Kirottu" <Kirottu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: securefs
Date: Tue, 07 Oct 2025 06:21:23 +0000
Message-ID: <449370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449370
X-GitHub-Login: Kirottu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Try to add a program using securefs (like SiriKali) to your system config, and update to latest nixpkgs unstable.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308926273

### Relevant log output
```console
error: builder for '/nix/store/fafycx4if6zijvyw71mdxn7232m4nbk2-securefs-0.13.1.drv' failed with exit code 1;
       last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/1d33a8vysw9235y1hn20ymzb1w1dszlv-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/wdqcv91jn4bnw3k7m98792idvb4qjvyk-securefs-0.13.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/wdqcv91jn4bnw3k7m98792idvb4qjvyk-securefs-0.13.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/wdqcv91jn4bnw3k7m98792idvb4qjvyk-securefs-0.13.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/wdqcv91jn4bnw3k7m98792idvb4qjvyk-securefs-0.13.1/share/doc/securefs -DCMAKE_INSTALL_INFODIR=/nix/store/wdqcv91jn4bnw3k7m98792idvb4qjvyk-securefs-0.13.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/wdqcv91jn4bnw3k7m98792idvb4qjvyk-securefs-0.13.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/wdqcv91jn4bnw3k7m98792idvb4qjvyk-securefs-0.13.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/wdqcv91jn4bnw3k7m98792idvb4qjvyk-securefs-0.13.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/wdqcv91jn4bnw3k7m98792idvb4qjvyk-securefs-0.13.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/wdqcv91jn4bnw3k7m98792idvb4qjvyk-securefs-0.13.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/wdqcv91jn4bnw3k7m98792idvb4qjvyk-securefs-0.13.1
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
```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kirottu/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kirottu/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kirottu/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kirottu/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/23a2fc0ha64j2ygaq8b9gaqc5sb0whf7-lix-2.93.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

Package has no maintainers.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449370
