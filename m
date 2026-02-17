From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: networkmanager
Date: Tue, 17 Feb 2026 18:08:50 +0000
Message-ID: <491458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491458
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

https://github.com/NixOS/nixpkgs/pull/490869 appears to break cross-compilation.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

I cannot find Hydra attempting to build networkmanager in cross-compilation, but I may have missed something; sorry.

### Relevant log output
```console
networkmanager> [885/893] Generating src/libnm-client-impl/NM-1.0.typelib with a custom command             
networkmanager> [886/893] Generating src/libnm-client-impl/nm-settings-docs-gir-nmcli.xml with a custom command (wrapped by meson because command contains newlines)
networkmanager> FAILED: [code=1] src/libnm-client-impl/nm-settings-docs-gir-nmcli.xml                                                                                                                                                         
networkmanager> /nix/store/mvkshngn5hq72g6m85anrydjgyqw25yf-meson-1.9.1/bin/meson --internal exe --unpickle /build/NetworkManager-1.56.0/build/meson-private/meson_exe_env_2c0ac38d24bb0d7b90293d027dcc65b7dd2daa25.dat
networkmanager> while executing ['/nix/store/aqg3l77sxa31bi3dgk1xwxhqb6sbwp93-coreutils-9.9/bin/env', 'GI_TYPELIB_PATH=/build/NetworkManager-1.56.0/build/src/libnm-client-impl:/nix/store/b07hlkx01z3024fffa8qw7hjk06qg2d1-glib-armv7l-unknown-linux-gnueabihf-2.86.3/lib/girepository-1.0:/nix/store/dlh7r7v6i7k5sw7vy4vpx1jgf5dm8a43-gobject-introspection-armv7l-unknown-linux-gnueabihf-1.86.0/lib/girepository-1.0:/nix/store/ff7qhncb75i40sgyg3irmk7lsw6pkjfd-polkit-armv7l-unknown-li
nux-gnueabihf-127/lib/girepository-1.0:/nix/store/7qfhmpazaw8nx9gvrbxz7llx4g3pkrsg-modemmanager-armv7l-unknown-linux-gnueabihf-1.24.0/lib/girepository-1.0\n', 'LD_LIBRARY_PATH=/build/NetworkManager-1.56.0/build/src/libnm-client-impl', '/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/bin/python3', '/build/NetworkManager-1.56.0/tools/generate-docs-nm-settings-docs-gir.py', '--gir', 'src/libnm-client-impl/NM-1.0.gir', '--output', 'src/libnm-client-impl/nm-sett
ings-docs-gir-nmcli.xml', '--target', 'nmcli']                                                                                                                                                                                                
networkmanager> --- stdout ---                                                                                         
networkmanager>                                                                                                        
networkmanager> --- stderr ---                                                                                    
networkmanager>                                                                                                 
networkmanager> (process:5373): GLib-GIRepository-WARNING **: 17:35:33.533: Failed to load shared library '/nix/store/b07hlkx01z3024fffa8qw7hjk06qg2d1-glib-armv7l-unknown-linux-gnueabihf-2.86.3/lib/libgobject-2.0.so.0' referenced by the typelib: /nix/store/b07hlkx01z3024fffa8qw7hjk06qg2d1-glib-armv7l-unknown-linux-gnueabihf-2.86.3/lib/libgobject-2.0.so.0: wrong ELF class: ELFCLASS32
networkmanager>                                                                                               
networkmanager> (process:5373): GLib-GIRepository-WARNING **: 17:35:33.533: Failed to load shared library '/nix/store/b07hlkx01z3024fffa8qw7hjk06qg2d1-glib-armv7l-unknown-linux-gnueabihf-2.86.3/lib/libglib-2.0.so.0' referenced by the typelib: /nix/store/b07hlkx01z3024fffa8qw7hjk06qg2d1-glib-armv7l-unknown-linux-gnueabihf-2.86.3/lib/libglib-2.0.so.0: wrong ELF class: ELFCLASS32
networkmanager> Traceback (most recent call last):
networkmanager>   File "/build/NetworkManager-1.56.0/tools/generate-docs-nm-settings-docs-gir.py", line 13, in <module>                                                                                                                       
networkmanager>     from gi.repository import NM, GObject
networkmanager>   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
networkmanager>   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
networkmanager>   File "<frozen importlib._bootstrap>", line 921, in _load_unlocked
networkmanager>   File "<frozen importlib._bootstrap>", line 813, in module_from_spec
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/site-packages/gi/importer.py", line 144, in create_module
networkmanager>     importlib.import_module("gi.repository." + dep.split("-")[0])
networkmanager>     ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/importlib/__init__.py", line 88, in import_module
networkmanager>     return _bootstrap._gcd_import(name[level:], package, level)
networkmanager>            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
networkmanager>   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
networkmanager>   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
networkmanager>   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
networkmanager>   File "<frozen importlib._bootstrap>", line 921, in _load_unlocked
networkmanager>   File "<frozen importlib._bootstrap>", line 813, in module_from_spec
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/site-packages/gi/importer.py", line 144, in create_module
networkmanager>     importlib.import_module("gi.repository." + dep.split("-")[0])
networkmanager>     ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/importlib/__init__.py", line 88, in import_module
networkmanager>     return _bootstrap._gcd_import(name[level:], package, level)
networkmanager>            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
networkmanager>   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
networkmanager>   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
networkmanager>   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
networkmanager>   File "<frozen importlib._bootstrap>", line 921, in _load_unlocked
networkmanager>   File "<frozen importlib._bootstrap>", line 813, in module_from_spec
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/site-packages/gi/importer.py", line 145, in create_module
networkmanager>     return load_overrides(introspection_module)
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/site-packages/gi/overrides/__init__.py", line 128, in load_overrides
networkmanager>     override_mod = importlib.import_module(override_package_name)
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/importlib/__init__.py", line 88, in import_module
networkmanager>     return _bootstrap._gcd_import(name[level:], package, level)
networkmanager>            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/site-packages/gi/overrides/GLib.py", line 39, in <module>
networkmanager>     from gi import _option as option
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/site-packages/gi/_option.py", line 46, in <module>
networkmanager>     OPTION_CONTEXT_ERROR_QUARK = GLib.quark_to_string(GLib.option_error_quark())
networkmanager>                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^
networkmanager> gi._error.GError: gi-invoke-error-quark: Could not locate g_option_error_quark: /nix/store/b07hlkx01z3024fffa8qw7hjk06qg2d1-glib-armv7l-unknown-linux-gnueabihf-2.86.3/lib/libglib-2.0.so.0: wrong ELF class: ELFCLASS32 (1)
networkmanager> 
networkmanager> [887/893] Generating src/libnm-client-impl/nm-settings-docs-gir-dbus.xml with a custom command (wrapped by meson because command contains newlines)
networkmanager> FAILED: [code=1] src/libnm-client-impl/nm-settings-docs-gir-dbus.xml 
networkmanager> /nix/store/mvkshngn5hq72g6m85anrydjgyqw25yf-meson-1.9.1/bin/meson --internal exe --unpickle /build/NetworkManager-1.56.0/build/meson-private/meson_exe_env_0e0d598a0dd671f6728f1b0e3f2e3d86329b9d86.dat
networkmanager> while executing ['/nix/store/aqg3l77sxa31bi3dgk1xwxhqb6sbwp93-coreutils-9.9/bin/env', 'GI_TYPELIB_PATH=/build/NetworkManager-1.56.0/build/src/libnm-client-impl:/nix/store/b07hlkx01z3024fffa8qw7hjk06qg2d1-glib-armv7l-unknown-linux-gnueabihf-2.86.3/lib/girepository-1.0:/nix/store/dlh7r7v6i7k5sw7vy4vpx1jgf5dm8a43-gobject-introspection-armv7l-unknown-linux-gnueabihf-1.86.0/lib/girepository-1.0:/nix/store/ff7qhncb75i40sgyg3irmk7lsw6pkjfd-polkit-armv7l-unknown-li
nux-gnueabihf-127/lib/girepository-1.0:/nix/store/7qfhmpazaw8nx9gvrbxz7llx4g3pkrsg-modemmanager-armv7l-unknown-linux-gnueabihf-1.24.0/lib/girepository-1.0\n', 'LD_LIBRARY_PATH=/build/NetworkManager-1.56.0/build/src/libnm-client-impl', '/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/bin/python3', '/build/NetworkManager-1.56.0/tools/generate-docs-nm-settings-docs-gir.py', '--gir', 'src/libnm-client-impl/NM-1.0.gir', '--output', 'src/libnm-client-impl/nm-sett
ings-docs-gir-dbus.xml', '--target', 'dbus']
networkmanager> --- stdout ---
networkmanager> 
networkmanager> --- stderr ---
networkmanager> 
networkmanager> (process:5372): GLib-GIRepository-WARNING **: 17:35:33.534: Failed to load shared library '/nix/store/b07hlkx01z3024fffa8qw7hjk06qg2d1-glib-armv7l-unknown-linux-gnueabihf-2.86.3/lib/libgobject-2.0.so.0' referenced by the typelib: /nix/store/b07hlkx01z3024fffa8qw7hjk06qg2d1-glib-armv7l-unknown-linux-gnueabihf-2.86.3/lib/libgobject-2.0.so.0: wrong ELF class: ELFCLASS32
networkmanager> 
networkmanager> (process:5372): GLib-GIRepository-WARNING **: 17:35:33.534: Failed to load shared library '/nix/store/b07hlkx01z3024fffa8qw7hjk06qg2d1-glib-armv7l-unknown-linux-gnueabihf-2.86.3/lib/libglib-2.0.so.0' referenced by the typelib: /nix/store/b07hlkx01z3024fffa8qw7hjk06qg2d1-glib-armv7l-unknown-linux-gnueabihf-2.86.3/lib/libglib-2.0.so.0: wrong ELF class: ELFCLASS32
networkmanager> Traceback (most recent call last):
networkmanager>   File "/build/NetworkManager-1.56.0/tools/generate-docs-nm-settings-docs-gir.py", line 13, in <module>
networkmanager>     from gi.repository import NM, GObject
networkmanager>   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
networkmanager>   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
networkmanager>   File "<frozen importlib._bootstrap>", line 921, in _load_unlocked
networkmanager>   File "<frozen importlib._bootstrap>", line 813, in module_from_spec
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/site-packages/gi/importer.py", line 144, in create_module
networkmanager>     importlib.import_module("gi.repository." + dep.split("-")[0])
networkmanager>     ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/importlib/__init__.py", line 88, in import_module
networkmanager>     return _bootstrap._gcd_import(name[level:], package, level)
networkmanager>            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
networkmanager>   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
networkmanager>   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
networkmanager>   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
networkmanager>   File "<frozen importlib._bootstrap>", line 921, in _load_unlocked
networkmanager>   File "<frozen importlib._bootstrap>", line 813, in module_from_spec
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/site-packages/gi/importer.py", line 144, in create_module
networkmanager>     importlib.import_module("gi.repository." + dep.split("-")[0])
networkmanager>     ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/importlib/__init__.py", line 88, in import_module
networkmanager>     return _bootstrap._gcd_import(name[level:], package, level)
networkmanager>            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
networkmanager>   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
networkmanager>   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
networkmanager>   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
networkmanager>   File "<frozen importlib._bootstrap>", line 921, in _load_unlocked
networkmanager>   File "<frozen importlib._bootstrap>", line 813, in module_from_spec
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/site-packages/gi/importer.py", line 145, in create_module
networkmanager>     return load_overrides(introspection_module)
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/site-packages/gi/overrides/__init__.py", line 128, in load_overrides
networkmanager>     override_mod = importlib.import_module(override_package_name)
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/importlib/__init__.py", line 88, in import_module
networkmanager>     return _bootstrap._gcd_import(name[level:], package, level)
networkmanager>            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/site-packages/gi/overrides/GLib.py", line 39, in <module>
networkmanager>     from gi import _option as option
networkmanager>   File "/nix/store/p79pnc5kkpskhfdjz1pc4zgcsy6vfzcg-python3-3.13.11-env/lib/python3.13/site-packages/gi/_option.py", line 46, in <module>
networkmanager>     OPTION_CONTEXT_ERROR_QUARK = GLib.quark_to_string(GLib.option_error_quark())
networkmanager>                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^
networkmanager> gi._error.GError: gi-invoke-error-quark: Could not locate g_option_error_quark: /nix/store/b07hlkx01z3024fffa8qw7hjk06qg2d1-glib-armv7l-unknown-linux-gnueabihf-2.86.3/lib/libglib-2.0.so.0: wrong ELF class: ELFCLASS32 (1)
networkmanager> 
networkmanager> ninja: build stopped: subcommand failed.
```
### Additional context

We're trying to run the build `python3` with host `GI_TYPELIB_PATH` components. :(

### System metadata

 - system: `"powerpc64le-linux"`
 - host os: `Linux 6.12.17-powerpc64le-64k`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0
System type: powerpc64le-linux
Additional system types: aarch64-linux, armv5tel-linux, armv6l-linux, armv7a-linux, armv7l-linux, x86_64-linux
Features: gc, signed-caches
System configuration file: /dozer/nwf/src/nixos/nwf/nix.conf
User configuration files: /home/nwf/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6rrarrpari5n7252gcnzv3z1l673ffmm-lix-2.95.0-pre-20260207_b983c1533653/share`

### Notify maintainers

@obadz @jtojnar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491458
