From: "SpirosKar" <SpirosKar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/services/x11/xserver.nix: Gnome wrong Greek layout set from xkb layout option
Date: Fri, 29 May 2026 11:31:25 +0000
Message-ID: <525532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525532
X-GitHub-Login: SpirosKar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Hello,
Sorry If my report is misplace or it's possible to be not Nixos problem
I install Gnome on Nixos Unstable, I start on Version *26.05*, and have set my *xkb layout* on the configuration.nix file, show I don't need to do it every time I try new Desktop.
Before installing Gnome I was trying Pantheon, not delete any file from my home folder. Bellow is my configuration for reference.

# Nix config on configuration.nix file
```nix
...
services = {
 displayManager.gdm = {
  enable= true;
  autoSuspend = true;
 };
 desktopManager = {
  plasma6.enable = true;
  gnome.enable = true;
 };
 xserver.xkb = {
  layout = "us, gr"; # English USA, Greek
  variant = ","; # Like Dvorak, Coleman, etc
  model = "pc86"; # Laptop keyboard size
  options = "grp:alt_shift_toggle, grp:win_space_toggle, eurosign:5, eurosign:e";
 };
};
...
```

# The layout Problem
Now the problem is when I open Gnome for the first time I could not able to change my keyboard layout to Greek language, no layout indicator on the top bar as I expect because I already has my configs set.
On the **Gnome Setting > Keyboard > Input Source** the *English (US)* is there but bellow it has a option write *gr* and not *Greek* us suppose to be. On plasma it work correctly.

### Steps to reproduce


- [ ] Set xserver.xkb.layout = "us, gr"; # English USA, Greek
- [ ] Install Gnome DE with GDM.
- [ ] Start Gnome session

### Expected behaviour

Change keyboard layout without taking other actions than the already on configuration.nix file.

Show the Keyboard Language indicator on the top bar to be able to change laguages.

On the **Gnome Setting > Keyboard > Input Source** show *English (US)* and *Greek* to be there already.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

~> nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/vp1i814m5cqfzh22bl76s1k9bc8iikkv-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.5, NixOS, 26.05 (Yarara), 26.05.20260510.da5ad66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/5fkl1zj2m7myca74lqnanvj1mblj2776-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/lyj93gfxpqnf5m7h3xris8qrp4a0bvzb-lix-2.95.2/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/vp1i814m5cqfzh22bl76s1k9bc8iikkv-source`



### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/525532
