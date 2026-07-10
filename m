From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vulkan-validation-layers
Date: Fri, 10 Jul 2026 11:08:30 +0000
Message-ID: <540288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540288
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

try building vulkan-validation-layers

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/337091334

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/98bji5dx9arg1wzc801qlz8kcm4vvk4l-source
source root is source
separate-debug-info: recording checksum of source files for debug support...
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/liqivdra7ivdrfp85rpi4wmchjmzf10r-vulkan-validation-layers-1.4.350.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/liqivdra7ivdrfp85rpi4wmchjmzf10r-vulkan-validation-layers-1.4.350.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/liqivdra7ivdrfp85rpi4wmchjmzf10r-vulkan-validation-layers-1.4.350.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/liqivdra7ivdrfp85rpi4wmchjmzf10r-vulkan-validation-layers-1.4.350.0/share/doc/VVL -DCMAKE_INSTALL_INFODIR=/nix/store/liqivdra7ivdrfp85rpi4wmchjmzf10r-vulkan-validation-layers-1.4.350.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/liqivdra7ivdrfp85rpi4wmchjmzf10r-vulkan-validation-layers-1.4.350.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/liqivdra7ivdrfp85rpi4wmchjmzf10r-vulkan-validation-layers-1.4.350.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/liqivdra7ivdrfp85rpi4wmchjmzf10r-vulkan-validation-layers-1.4.350.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/liqivdra7ivdrfp85rpi4wmchjmzf10r-vulkan-validation-layers-1.4.350.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/liqivdra7ivdrfp85rpi4wmchjmzf10r-vulkan-validation-layers-1.4.350.0/lib -DCMAKE_STRIP=/nix/store/vdaz6sk455r8sbpi7wzaf9vlz5i9yyvx-gcc-wrapper-15.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/vdaz6sk455r8sbpi7wzaf9vlz5i9yyvx-gcc-wrapper-15.2.0/bin/ranlib -DCMAKE_AR=/nix/store/vdaz6sk455r8sbpi7wzaf9vlz5i9yyvx-gcc-wrapper-15.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/liqivdra7ivdrfp85rpi4wmchjmzf10r-vulkan-validation-layers-1.4.350.0 -DBUILD_LAYER_SUPPORT_FILES=ON -Wno-dev
-- The CXX compiler identification is GNU 15.2.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/vdaz6sk455r8sbpi7wzaf9vlz5i9yyvx-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
Starting builds in /build/source/external/Release/64
Traceback (most recent call last):
  File "/build/source/scripts/update_deps.py", line 983, in <module>
    main()
    ~~~~^^
  File "/build/source/scripts/update_deps.py", line 969, in main
    repo.Checkout()
    ~~~~~~~~~~~~~^^
  File "/build/source/scripts/update_deps.py", line 490, in Checkout
    self.Clone()
    ~~~~~~~~~~^^
  File "/build/source/scripts/update_deps.py", line 439, in Clone
    command_output(['git', 'clone', self.url, '.'], self.repo_dir)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/scripts/update_deps.py", line 325, in command_output
    result = subprocess.run(cmd, cwd=directory, capture_output=True, text=True, errors='replace')
  File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/subprocess.py", line 555, in run
    with Popen(*popenargs, **kwargs) as process:
         ~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/subprocess.py", line 1039, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                        pass_fds, cwd, env,
                        ^^^^^^^^^^^^^^^^^^^
    ...<5 lines>...
                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/subprocess.py", line 1990, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'git'
CMake Error at scripts/CMakeLists.txt:133 (message):
  Could not run update_deps.py which is necessary to download dependencies.


-- Configuring incomplete, errors occurred!
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11pre1027867.d407951447dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/julia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/julia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/julia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/julia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/julia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/087f28sa7k0b62dc8v8id25x85v2fnpw-gnome-settings-daemon-50.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/vjdi2nfyh74xnych9c6hk51il4jch2c6-lix-2.95.2/share`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

### Notify maintainers

@Ralith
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
GitHub: https://github.com/NixOS/nixpkgs/issues/540288
