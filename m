From: "EvilBoi123" <EvilBoi123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hyprpolkitagent
Date: Wed, 11 Nov 2026 04:06:21 +0000
Message-ID: <586547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586547
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix build github:nixos/nixpkgs/master#hyprpolkitagent

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/353064364

### Relevant log output

```console
error: Cannot build '/nix/store/gv4b1gpzfch52l723xjslq620gcmhwra-hyprpolkitagent-0.2.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/rqzb7n90ld5z523sd6qgk6wrlvbz92c8-hyprpolkitagent-0.2.0
       Last 25 log lines:
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/rqzb7n90ld5z523sd6qgk6wrlvbz92c8-hyprpolkitagent-0.2.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/rqzb7n90ld5z523sd6qgk6wrlvbz92c8-hyprpolkitagent-0.2.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/rqzb7n90ld5z523sd6qgk6wrlvbz92c8-hyprpolkitagent-0.2.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/rqzb7n90ld5z523sd6qgk6wrlvbz92c8-hyprpolkitagent-0.2.0/share/doc/hpa -DCMAKE_INSTALL_INFODIR=/nix/store/rqzb7n90ld5z523sd6qgk6wrlvbz92c8-hyprpolkitagent-0.2.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/rqzb7n90ld5z523sd6qgk6wrlvbz92c8-hyprpolkitagent-0.2.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/rqzb7n90ld5z523sd6qgk6wrlvbz92c8-hyprpolkitagent-0.2.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/rqzb7n90ld5z523sd6qgk6wrlvbz92c8-hyprpolkitagent-0.2.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/rqzb7n90ld5z523sd6qgk6wrlvbz92c8-hyprpolkitagent-0.2.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/rqzb7n90ld5z523sd6qgk6wrlvbz92c8-hyprpolkitagent-0.2.0/lib -DCMAKE_STRIP=/nix/store/ya3rp8ff3rx79sfasf52p8b1irpg08ai-gcc-wrapper-16.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/ya3rp8ff3rx79sfasf52p8b1irpg08ai-gcc-wrapper-16.2.0/bin/ranlib -DCMAKE_AR=/nix/store/ya3rp8ff3rx79sfasf52p8b1irpg08ai-gcc-wrapper-16.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/rqzb7n90ld5z523sd6qgk6wrlvbz92c8-hyprpolkitagent-0.2.0
       > -- The CXX compiler identification is GNU 16.2.0
       > -- Detecting CXX compiler ABI info
       > -- Detecting CXX compiler ABI info - done
       > -- Check for working CXX compiler: /nix/store/ya3rp8ff3rx79sfasf52p8b1irpg08ai-gcc-wrapper-16.2.0/bin/g++ - skipped
       > -- Detecting CXX compile features
       > -- Detecting CXX compile features - done
       > -- Found PkgConfig: /nix/store/mhq8zg6nwlv2fjhqac0ikvl9f541irp3-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
       > -- Checking for modules 'hyprutils;hyprtoolkit;hyprgraphics;hyprlang;pixman-1;libdrm;sdbus-c++>=2'
       > --   Package 'glesv2', required by 'hyprgraphics', not found
       > --   Package 'glesv2', required by 'hyprgraphics', not found
       > CMake Error at /nix/store/9xdayymn5yh1c98hg12d13d3ir0sxd4x-cmake-4.4.4/share/cmake-4.4/Modules/FindPkgConfig.cmake:1093 (message):
       >   The following required packages were not found:
       >
       >    - hyprtoolkit
       >    - hyprgraphics
       >
       > Call Stack (most recent call first):
       >   /nix/store/9xdayymn5yh1c98hg12d13d3ir0sxd4x-cmake-4.4.4/share/cmake-4.4/Modules/FindPkgConfig.cmake:1166 (_pkg_check_modules_internal)
       >   CMakeLists.txt:13 (pkg_check_modules)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/gv4b1gpzfch52l723xjslq620gcmhwra-hyprpolkitagent-0.2.0.drv
```

### Additional context

_No response_

### System metadata

cancel@nixos ~ [1]> nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (18.7 KiB download, 60.0 KiB unpacked):
  /nix/store/z2wyfgcxn7brfklv373fz0l9k8b5pwsg-stdenv-linux
copying path '/nix/store/z2wyfgcxn7brfklv373fz0l9k8b5pwsg-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.3, NixOS, 26.11 (Zokor), 26.11.20261109.8920096`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/3h9dmixa0cybyi55ax6c0f0ickjkxzpp-source`

### Notify maintainers

@khaneliman @JohnRTitor @NotAShelf @donovanglover @fufexan 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586547
