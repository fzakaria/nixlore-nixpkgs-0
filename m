From: "wjtje" <wjtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] account-service-util: enable strictDeps
Date: Sat, 21 Nov 2026 17:46:58 +0000
Message-ID: <591388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591388
X-GitHub-Login: wjtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross-compiling `account-service-util` the wrong dependencies would be linked causing the set-session command to not work.
```sh
[nixos@nixos:/nix/store]$ ./xqqg3v4big7w885wynq01dvl1mfw2ycd-set-session-riscv64-unknown-linux-gnu/bin/set-session

(process:1655): GLib-GIRepository-WARNING **: 17:43:49.506: Failed to load shared library '/nix/store/37zwxk2vpby34jj40in6ia1i5566zca9-glib-2.88.3/lib/libgobject-2.0.so.0' referenced by the typelib: /nix/store/37zwxk2vpby34jj40in6ia1i5566zca9-glib-2.88.3/lib/libgobject-2.0.so.0: cannot open shared object file: No such file or directory

(process:1655): GLib-GIRepository-WARNING **: 17:43:49.508: Failed to load shared library '/nix/store/37zwxk2vpby34jj40in6ia1i5566zca9-glib-2.88.3/lib/libglib-2.0.so.0' referenced by the typelib: /nix/store/37zwxk2vpby34jj40in6ia1i5566zca9-glib-2.88.3/lib/libglib-2.0.so.0: cannot open shared object file: No such file or directory
Traceback (most recent call last):
  File "/nix/store/xqqg3v4big7w885wynq01dvl1mfw2ycd-set-session-riscv64-unknown-linux-gnu/bin/..set-session-wrapped-wrapped", line 7, in <module>
    from gi.repository import AccountsService, GLib
  File "<frozen importlib._bootstrap>", line 1369, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1340, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 921, in _load_unlocked
  File "<frozen importlib._bootstrap>", line 813, in module_from_spec
  File "/nix/store/qk0khwl69blfc4miiwk66cd1406i3bz4-python3.13-pygobject-3.56.3-riscv64-unknown-linux-gnu/lib/python3.13/site-packages/gi/importer.py", line 144, in create_module
    importlib.import_module("gi.repository." + dep.split("-")[0])
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6v0gsp79k0j9sfy9hgh7rx4bvcqvx69m-python3-riscv64-unknown-linux-gnu-3.13.18/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1404, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1369, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1340, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 921, in _load_unlocked
  File "<frozen importlib._bootstrap>", line 813, in module_from_spec
  File "/nix/store/qk0khwl69blfc4miiwk66cd1406i3bz4-python3.13-pygobject-3.56.3-riscv64-unknown-linux-gnu/lib/python3.13/site-packages/gi/importer.py", line 144, in create_module
    importlib.import_module("gi.repository." + dep.split("-")[0])
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6v0gsp79k0j9sfy9hgh7rx4bvcqvx69m-python3-riscv64-unknown-linux-gnu-3.13.18/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1404, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1369, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1340, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 921, in _load_unlocked
  File "<frozen importlib._bootstrap>", line 813, in module_from_spec
  File "/nix/store/qk0khwl69blfc4miiwk66cd1406i3bz4-python3.13-pygobject-3.56.3-riscv64-unknown-linux-gnu/lib/python3.13/site-packages/gi/importer.py", line 145, in create_module
    return load_overrides(introspection_module)
  File "/nix/store/qk0khwl69blfc4miiwk66cd1406i3bz4-python3.13-pygobject-3.56.3-riscv64-unknown-linux-gnu/lib/python3.13/site-packages/gi/overrides/__init__.py", line 128, in load_overrides
    override_mod = importlib.import_module(override_package_name)
  File "/nix/store/6v0gsp79k0j9sfy9hgh7rx4bvcqvx69m-python3-riscv64-unknown-linux-gnu-3.13.18/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qk0khwl69blfc4miiwk66cd1406i3bz4-python3.13-pygobject-3.56.3-riscv64-unknown-linux-gnu/lib/python3.13/site-packages/gi/overrides/GLib.py", line 589, in <module>
    MainLoop = override(MainLoop)
  File "/nix/store/qk0khwl69blfc4miiwk66cd1406i3bz4-python3.13-pygobject-3.56.3-riscv64-unknown-linux-gnu/lib/python3.13/site-packages/gi/overrides/__init__.py", line 209, in override
    assert g_type != TYPE_NONE
           ^^^^^^^^^^^^^^^^^^^
AssertionError
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
  - [x] riscv64-linux (Using cross-compilation)
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591388
base-commit: 4a5ea0bab25dfaa435429825c9add4c5f730b235
