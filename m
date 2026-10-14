From: "rosscarter154" <rosscarter154@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pygobject3: avoid leaking native python when cross compiling
Date: Wed, 14 Oct 2026 21:07:40 +0000
Message-ID: <574145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574145
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Declaring a runtime propagated build input on gobject-introspection propagates `glib.dev` based on how the python propagated build inputs get resolved. This means that when we cross compile, the `glib.dev` scripts with a python shebang in them get patched to the native python interpreter rather than the hosts. The result is that a cross compiled pygobject3 will transitively depend on a native python interpreter that cannot be executed on the cross system, causing north of 200MB of wasted closure space.

The fix in this PR is to use the gobject-introspection setup hook in the propagatedNativeSetupHooks to properly build the dependent packages which need the `GI_TYPELIB_PATH` set, but in a way that does not bring a native python into the host closure.

I used Claude Opus 4.7 with root causing this issue and testing the fix.

The following is a condensed excerpt from our testing session:

```
  - Native builds of 8 pygobject3 consumers (pygobject3, pydbus, mpris-server,
    nbxmpp, dasbus, autobahn, urwid, notify2) — all succeed; pythonImportsCheck
    fires for the ones that have it, including nbxmpp (imports libsoup, a
    non-GLib typelib).
  - Cross-closure audit (aarch64) on 7 derivations: all have 0 native-python /
    0 gobject-introspection refs except nbxmpp, whose remaining 2 native-python
    / 4 g-i refs come from nbxmpp's own explicit gobject-introspection
    propagation, not pygobject3. apparmor-utils matches the commit's claimed 74
    paths exactly.
  - Cross runtime via qemu-user (clean env, no GI_TYPELIB_PATH set): aarch64
    python imports GLib, Gio, pydbus under qemu-user.
  - Synthetic propagation test (buildPythonPackage with
    propagatedBuildInputs=[pygobject3] + buildInputs=[libnotify]): both native
    and cross builds correctly populate GI_TYPELIB_PATH from the setup hook;
    native build imports Notify + exercises MainLoop/Settings/init.
  - Dead-propagation audit: nixpkgs has 0 gi.repository imports of any typelib
    shipped by gobject-introspection-the-package (other than GIRepository, used
    by blivet with its own runtime path injection) — so dropping it from
    pygobject3's propagation doesn't orphan anyone.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574145
base-commit: f14b19bbb7df21de44c76bf2afd4d600a8a361dc
