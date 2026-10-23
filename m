From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.tkinter-gl: build tkgl against correct tcl/tk version
Date: Fri, 23 Oct 2026 03:41:50 +0000
Message-ID: <577646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577646
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/550836 got merged `tkinter-gl` has been broken (and hence so too large parts of SnapPy) on Python 3.14.

The reason is simply that [TkGL](https://github.com/NixOS/nixpkgs/blob/3a740d481af408c8a587d626516e1a96e80d0375/pkgs/by-name/tk/tkgl/package.nix#L1) is being built against Nixpkgs' default `tcl`/`tk` (i.e. version 8.6) while `tkinter` is being built against `tcl-9_0`/`tk-9_0`.

To fix this I put the `tcl`/`tk` packages used to build `tkinter` under `tkinter.passthru`, and referenced those when defining `tkinter-gl`. I ended up moving `tkgl` under `tclPackages` to help with this.

I added a test that exercises `tkinter-gl` properly and fails without the fix, e.g. on 7d8a79676b7881468c1c4481dcff869cad5857ce:
```
> Running phase: installCheckPhase
> Traceback (most recent call last):
>   File "/nix/store/29nv55mb5mxgdw7ddqqrjhqdx6i8ha4c-square.py", line 19, in <module>
>     surface = SquareWidget(root)
>   File "/nix/store/6zpkhbd60najhc4rinycj6wwfg5ii2ly-python3.14-tkinter-gl-1.1/lib/python3.14/site-packages/tkinter_gl/__init__.py", line 46, in __init__
>     parent.tk.call('package', 'require', 'Tkgl')
>     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> _tkinter.TclError: couldn't load file "/nix/store/6zpkhbd60najhc4rinycj6wwfg5ii2ly-python3.14-tkinter-gl-1.1/lib/python3.14/site-packages/tkinter_gl/tk/Tkgl1.2.1/libtcl9Tkgl1.2.1.so": /nix/store/6zpk…
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577646
base-commit: 7acaf3803f5c0b35613861aab5e604168a3b20ca
