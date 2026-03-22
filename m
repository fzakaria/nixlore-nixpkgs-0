From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ibus-engines.mozc not enumerated on NixOS unstable: ibus-with-plugins only points to share/ibus/component/, while Mozc installs into share/ibus/components/
Date: Sun, 22 Mar 2026 03:59:07 +0000
Message-ID: <502103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502103
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Summary

On NixOS unstable, `ibus-engines.mozc` appears to be broken in a GNOME session.

Mozc may appear in the GNOME input sources UI in some states, but it does not actually function:
- no IBus/Mozc indicator appears in the top-right status area
- switching to Mozc is impossible
- `ibus list-engine` does not show Mozc at all

This looks like a regression in how `ibus-with-plugins` and `ibus-engines.mozc` interact.

### Environment

- NixOS unstable
- nixpkgs rev: `9cf7092bdd603554bd8b63c216e8943cf9b12512`
- home-manager rev: `9670de2921812bc4e0452f6e3efd8c859696c183`
- Desktop session: GNOME
- Input method: IBus

Relevant NixOS configuration:
```nix
i18n.inputMethod.enable = true;
i18n.inputMethod.type = "ibus";
i18n.inputMethod.ibus.engines = with pkgs.ibus-engines; [ mozc ];
```
### Reproduction

1. Boot a NixOS system on unstable with:
   - GNOME
   - `i18n.inputMethod.type = "ibus"`
   - `i18n.inputMethod.ibus.engines = with pkgs.ibus-engines; [ mozc ];`
2. Log into GNOME.
3. Open the keyboard/input sources UI and add/select Mozc if shown.
4. Check the available IBus engines:
```sh
ibus list-engine | grep mozc
```
5. Check the current engine:
```sh
ibus engine
```
### Expected behavior

- Mozc should be enumerated by IBus
- `ibus list-engine` should include Mozc
- GNOME should allow switching to Mozc
- the IBus/Mozc indicator should appear normally when active

### Actual behavior

- Mozc is not usable
- no top-right IBus/Mozc indicator appears
- switching to Mozc is impossible
- `ibus list-engine | grep mozc` returns nothing
- `ibus engine` stays on `xkb:jp::jpn`

Observed outputs:
```sh
readlink -f "$(which ibus)"
# /nix/store/2l3d8fn6y5dn7r5ahrhzzfs7klypim9h-ibus-with-plugins-1.5.33/bin/ibus

nixos-option i18n.inputMethod.type
# "ibus"

nixos-option i18n.inputMethod.ibus.engines
# [ <derivation mozc-2.30.5544.102> ]

ibus list-engine | grep mozc
# no output

ibus engine
# xkb:jp::jpn
```
### Root-cause hypothesis

This looks like a path mismatch between the IBus wrapper and the Mozc package layout.

The wrapped `ibus` binary exports:
```sh
IBUS_COMPONENT_PATH=/nix/store/2l3d8fn6y5dn7r5ahrhzzfs7klypim9h-ibus-with-plugins-1.5.33/share/ibus/component/
```
But Mozc is installed under:
```sh
/nix/store/ra48v9kvw01r1v724r72lzigsm5qlf4n-mozc-2.30.5544.102/share/ibus/components/mozc.xml
```
And the merged system profile contains both:
```sh
/run/current-system/sw/share/ibus/component  -> ...ibus-with-plugins.../share/ibus/component
/run/current-system/sw/share/ibus/components -> ...mozc.../share/ibus/components
```
So `ibus-with-plugins` seems to direct IBus only to `share/ibus/component/`, while `mozc.xml` is being installed into `share/ibus/components/`.

That would explain why Mozc is not enumerated as an IBus engine.

### Likely offending code paths

`ibus-with-plugins` hardcodes `IBUS_COMPONENT_PATH` to the singular directory:

- `pkgs/tools/inputmethods/ibus/wrapper.nix`
  - sets `IBUS_COMPONENT_PATH` to `"$out/share/ibus/component/"`

Mozc installs its component XML into the plural directory:

- `pkgs/by-name/mo/mozc/package.nix`
  - installs `bazel-bin/unix/ibus/mozc.xml` to `"$out/share/ibus/components/mozc.xml"`

The most likely regression point is the Mozc packaging change in:

- `2549b02fff44` (`mozc: make ibus dependency optional (opt-in)`)
- possibly later refined by `e1e86345483f`

That change replaced the previous package install flow and now explicitly installs `mozc.xml` into `share/ibus/components/`.

### Possible fix directions

One of these seems needed:

1. Install Mozc's XML into `share/ibus/component/mozc.xml` instead of `share/ibus/components/mozc.xml`
2. Or make `ibus-with-plugins` expose both directories to IBus, if that is the intended supported layout

A minimal targeted fix would probably be changing Mozc to install into the singular `component/` path, since that matches the current `ibus-with-plugins` wrapper and other IBus engine packaging in nixpkgs.

### Additional notes

I previously had a working IBus/Mozc setup with older inputs, so this appears to be a regression on unstable rather than a configuration issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502103
