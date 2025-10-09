From: "fredrikr79" <fredrikr79@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xss-lock
Date: Thu, 09 Oct 2025 12:53:31 +0000
Message-ID: <450274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450274
X-GitHub-Login: fredrikr79
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- lock newest version of nixpkgs unstable
- attempt to build a flake where a package depends on xss-lock

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/309211809

### Relevant log output
```console
building the system configuration...
error: Cannot build '/nix/store/9yshrfm16da6skmbjjmx3q5id8k18n4y-xss-lock-unstable-2018-05-31.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0h2jmk6wljy1xs6akcgxqq8d0rx136dm-xss-lock-unstable-2018-05-31
       Last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/66hh444ggl05h184y3ib91a2bl8wif8p-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/0h2jmk6wljy1xs6akcgxqq8d0rx136dm-xss-lock-unstable-2018-05-31/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/0h2jmk6wljy1xs6akcgxqq8d0rx136dm-xss-lock-unstable-2018-05-31/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/0h2jmk6wljy1xs6akcgxqq8d0rx136dm-xss-lock-unstable-2018-05-31/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/0h2jmk6wljy1xs6akcgxqq8d0rx136dm-xss-lock-unstable-2018-05-31/share/doc/xss-lock -DCMAKE_INSTALL_INFODIR=/nix/store/0h2jmk6wljy1xs6akcgxqq8d0rx136dm-xss-lock-unstable-2018-05-31/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/0h2jmk6wljy1xs6akcgxqq8d0rx136dm-xss-lock-unstable-2018-05-31/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/0h2jmk6wljy1xs6akcgxqq8d0rx136dm-xss-lock-unstable-2018-05-31/include -DCMAKE_INSTALL_SBINDIR=/nix/store/0h2jmk6wljy1xs6akcgxqq8d0rx136dm-xss-lock-unstable-2018-05-31/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/0h2jmk6wljy1xs6akcgxqq8d0rx136dm-xss-lock-unstable-2018-05-31/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/0h2jmk6wljy1xs6akcgxqq8d0rx136dm-xss-lock-unstable-2018-05-31/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/0h2jmk6wljy1xs6akcgxqq8d0rx136dm-xss-lock-unstable-2018-05-31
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

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-zen1, NixOS, 25.11 (Xantusia), 25.11.20251008.ef8cf06`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/dfwzrsz4agdsqq2gqh6qmpmhmr1bfiyr-source`

### Notify maintainers

@malyn @offlinehacker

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450274
