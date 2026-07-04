From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/phosh: `GTK_IM_MODULE=ibus` was Injected via `gnome.core-os-services` breaks on-screen keyboard auto-activation in GTK apps
Date: Sat, 04 Jul 2026 13:46:57 +0000
Message-ID: <538381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538381
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Enabling `services.xserver.desktopManager.phosh.enable = true` causes `GTK_IM_MODULE=ibus`, `QT_IM_MODULE=ibus`, and `XMODIFIERS=@im=ibus` to be injected into the Phosh user session. On a touch-only device this routes GTK/libadwaita text entry through IBus instead of the Wayland `text-input` protocol, so on-screen keyboards (Stevia, squeekboard) never auto-activate in GTK apps — only in terminals that ignore `GTK_IM_MODULE`.

The chain:

1. `nixos/phosh` forces:
   
    https://github.com/NixOS/nixpkgs/blob/a39542d367c179cfee4069fc760b8120a13b4f51/nixos/modules/services/x11/desktop-managers/phosh.nix#L240-L241

2. `nixos/gnome` sets under `core-os-services`:

    https://github.com/NixOS/nixpkgs/blob/eaf9c05ffb8c1a76c5631341fdca1935e36e3ac7/nixos/modules/services/desktop-managers/gnome.nix#L323-L326

3. `nixos/ibus` then exports:
   
    https://github.com/NixOS/nixpkgs/blob/a39542d367c179cfee4069fc760b8120a13b4f51/nixos/modules/i18n/input-method/ibus.nix#L89-L95

The `i18n.inputMethod` opinion is reasonable for desktop GNOME (where IBus is the expected IM framework for CJK input on physical keyboards), but it lives at the `core-os-services` layer, which Phosh reuses as shared infrastructure. Phosh's primary target is touch devices (PinePhone, Librem 5, tablets), where the input path is Wayland `zwp_text_input_v3` + an OSK, and the IBus env-var injection actively breaks that path. The net effect: every Phosh user either overrides this off themselves, or their OSK silently doesn't work in GTK apps.

### Steps to reproduce

```nix
services.xserver.desktopManager.phosh.enable = true;
environment.systemPackages = [ pkgs.stevia ]; # or squeekboard
```

Boot into the Phosh session, open any GTK/libadwaita search field (e.g. `phosh-mobile-settings` or `gnome-control-center`), focus it.

### Expected behaviour

No input method configured by default, so stevia works as expected

- **Expected:** OSK auto-activates via `text-input`.
- **Actual:** OSK does not appear.

### Screenshots

_No response_

### Relevant log output

```console
$ systemctl --user show-environment | grep -E 'GTK_IM_MODULE|QT_IM_MODULE|XMODIFIERS'
GTK_IM_MODULE=ibus
QT_IM_MODULE=ibus
XMODIFIERS=@im=ibus
```

### Additional context

#### Workaround

Workarounds that restore the OSK:

- System-wide: `i18n.inputMethod.enable = false;` (both upstream assignments are `mkDefault`, so a plain value wins).
- Per-launch: `env -u GTK_IM_MODULE -u QT_IM_MODULE -u XMODIFIERS phosh-mobile-settings`

#### Possible fixes

1. **Architectural:** Move `i18n.inputMethod.*` out of `core-os-services` and into the GNOME desktop-manager module proper. Phosh would stop inheriting it, while desktop GNOME keeps current behavior.
2. **Smaller:** In the phosh module, override the inherited default off, e.g.:
   ```nix
   i18n.inputMethod.enable = lib.mkOverride 900 false;
   ```
   (priority between `mkDefault` 1000 and a plain 100, so it's off for Phosh by default, yet users who genuinely want IBus on a Phosh/convertible device can still enable it explicitly).

Happy to open a PR for either direction if there's agreement.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.11 (Zokor), 26.11.20260629.7a1a647`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/5h5kl81y2l0sgy331sfdqqq2bwnw867w-source`

### Notify maintainers

cc @armelclo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/538381
