From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librewolf: firefox module selected language packs fail for librewolf 161.0.1-1
Date: Sat, 05 Dec 2026 09:35:23 +0000
Message-ID: <597863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597863
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When adding
```
  programs.firefox = {
    enable = true;
     package = pkgs.librewolf;

    languagePacks = [
      "de"
      "en-US"
      "en-GB"
    ];
};
environment.etc."firefox/policies/policies.json".target = "librewolf/policies/policies.json";
```
to my nix config, the resulting policy refers to
```
      "langpack-de@firefox.mozilla.org": {
        "install_url": "https://releases.mozilla.org/pub/firefox/releases/161.0.1-1/linux-x86_64/xpi/de.xpi",
        "installation_mode": "normal_installed"
      },
      "langpack-en-GB@firefox.mozilla.org": {
        "install_url": "https://releases.mozilla.org/pub/firefox/releases/161.0.1-1/linux-x86_64/xpi/en-GB.xpi",
        "installation_mode": "normal_installed"
      },
      "langpack-en-US@firefox.mozilla.org": {
        "install_url": "https://releases.mozilla.org/pub/firefox/releases/161.0.1-1/linux-x86_64/xpi/en-US.xpi",
        "installation_mode": "normal_installed"
      },
```
all three don't exist, resulting in an error on the `about:policies` page. I don't know if the `-1` suffix in the version number comes from upstream but it seems that the paths without it exist on the server and a diversion of the firefox version referenced in librewolf and the actual librewolf version would be needed. This problem will likely occur with every version with a suffix if mozilla doesn't carry that as well.

It might be user error but I didn't find a way to parametrize the module in a way to make this work.

### Steps to reproduce

see description.

- pick a nixpkgs version with the problem, for example 'b1b875982b17dabde9b4a37f3e229e74913e6db3'
- add firefox module with librewolf package with language packs to your nix config
- install  `161.0.1-1`
- launch librewolf
- visit `about:policies`
- visit `Errors` tab

### Minimal reproducer
```nix

```
### Expected behaviour

The language packs should get installed.

### Screenshots

https://github.com/user-attachments/assets/25fae5b8-f1b8-4f2e-9bf4-75bb0e7bac1d

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.7, NixOS, 27.05 (Axolotl), 27.05.20261204.d6789a3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/julia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/julia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/julia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/julia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/julia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ii0lk8zs0fglgj2vmv3g0yl0cvmay6a6-lix-2.95.4/share`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/albkj8wz7ynxwhlaxc9zlfndnky3kb1y-source`

### Notify maintainers

@azahi @fpletz @Hythera @mBornand @thbemme @wolfgangwalther

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597863
