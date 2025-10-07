From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: siril
Date: Tue, 07 Oct 2025 14:35:35 +0000
Message-ID: <449526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449526
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I updated and rebuilt to the latest version of nixos-unstable. It fails to build siril.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/309258715

### Relevant log output
```console
$ nix-upgrades-ff1d

building the system configuration...
error: Cannot build '/nix/store/qqhcahfgd2a54snhrqmqpjmj24gz550m-libcsptr-2.0.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xn4xbdh3ma6lrlvgpakng909h3gp58gz-libcsptr-2.0.4
       Last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/sd7d4lpdivsmack2jpfbkg5k1xikxmqb-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/xn4xbdh3ma6lrlvgpakng909h3gp58gz-libcsptr-2.0.4/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/xn4xbdh3ma6lrlvgpakng909h3gp58gz-libcsptr-2.0.4/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/xn4xbdh3ma6lrlvgpakng909h3gp58gz-libcsptr-2.0.4/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/xn4xbdh3ma6lrlvgpakng909h3gp58gz-libcsptr-2.0.4/share/doc/csptr -DCMAKE_INSTALL_INFODIR=/nix/store/xn4xbdh3ma6lrlvgpakng909h3gp58gz-libcsptr-2.0.4/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/xn4xbdh3ma6lrlvgpakng909h3gp58gz-libcsptr-2.0.4/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/xn4xbdh3ma6lrlvgpakng909h3gp58gz-libcsptr-2.0.4/include -DCMAKE_INSTALL_SBINDIR=/nix/store/xn4xbdh3ma6lrlvgpakng909h3gp58gz-libcsptr-2.0.4/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/xn4xbdh3ma6lrlvgpakng909h3gp58gz-libcsptr-2.0.4/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/xn4xbdh3ma6lrlvgpakng909h3gp58gz-libcsptr-2.0.4/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/xn4xbdh3ma6lrlvgpakng909h3gp58gz-libcsptr-2.0.4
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
         nix log /nix/store/qqhcahfgd2a54snhrqmqpjmj24gz550m-libcsptr-2.0.4.drv
error: Cannot build '/nix/store/fwg6f5vdc5wm56m2k7pinp69jp6dmkrq-criterion-2.4.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8k0hmbsyvqrqf5ildcv4fhi3dhly1wp0-criterion-2.4.2
         /nix/store/p1rdvcx95dj4dsdl6j2gkcvgmnbqnpk1-criterion-2.4.2-dev
error: Cannot build '/nix/store/ys7fd0nanvx6bnzsb19dql3lhb3ffz68-siril-1.2.6.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5lwbgnq9fgf0znchq1rzy1xhiyzsmg80-siril-1.2.6
error: Cannot build '/nix/store/lf21fax80cp7xr5xh31azbjjg2czj7pg-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c8m75sff3674j8izfk68dsh5c9xvcnrb-system-path
error: Cannot build '/nix/store/rhgxdfhqfzznxi89zpg828v5animkvxy-nixos-system-nixos-25.11.20251006.8913c16.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9sb88aqfvs14hsrry2rqbrlpj8hg0g7h-nixos-system-nixos-25.11.20251006.8913c16
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/bs/.config/nixos-config/#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.


$ nix log /nix/store/qqhcahfgd2a54snhrqmqpjmj24gz550m-libcsptr-2.0.4.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/sd7d4lpdivsmack2jpfbkg5k1xikxmqb-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKA>
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@returntoreality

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449526
