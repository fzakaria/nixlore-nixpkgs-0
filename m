From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prusa-slicer: saving password fails
Date: Sat, 26 Jul 2025 08:25:34 +0000
Message-ID: <428545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428545
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)
- Unstable (25.11)

### Describe the bug

Prusa-Slicer provides the possibility to login to `prusa-connect`, a service of the manufacturer to remotly connect and manage printers, pritn jobs etc.
The login works fine, though promts this error-message:
https://github.com/user-attachments/assets/6e7172fa-885d-44fa-b653-0a1d3b53a679
This results in login status being lost on application restart.

### Steps to reproduce

- Open `prusa-slicer`
- login to prusa account (login button is in the top right corner)

### Expected behaviour

The app should be able to store the password in a similar fashion as browser sessions do.

### Screenshots

_No response_

### Relevant log output
```console
>>> prusa-slicer
[2025-07-26 10:12:44.056541] [0x00007fc2529bc000] [error]   Failed to load credentials from the system password store.
10:12:46: Debug: window wxTreeCtrl@0x555cdf8c5840 ("treeCtrl") lost focus even though it didn't have it
10:12:46: Debug: window wxTreeCtrl@0x555cdf8c5840 ("treeCtrl") lost focus even though it didn't have it
10:12:46: Debug: window wxTreeCtrl@0x555cdf8c5840 ("treeCtrl") lost focus even though it didn't have it
10:12:46: Debug: window wxTreeCtrl@0x555cdf8c5840 ("treeCtrl") lost focus even though it didn't have it
10:12:46: Debug: window wxTreeCtrl@0x555cdf8c5840 ("treeCtrl") lost focus even though it didn't have it
10:12:46: Debug: window wxTreeCtrl@0x555cdf8c5840 ("treeCtrl") lost focus even though it didn't have it
[2025-07-26 10:13:42.303826] [0x00007fc2529bc000] [error]   WebViewDialog error: wxWEBVIEW_NAV_ERR_OTHER
[2025-07-26 10:13:44.566470] [0x00007fc2529bc000] [error]   Failed to save credentials to the system password store.
[2025-07-26 10:13:44.566488] [0x00007fc2529bc000] [error]   Failed to write tokens to the secret store.
```
### Additional context

Technically I am running from nixpkgs-unstable, selected `25.05` though, as prusa-slicer `2.92.0` has been backported.

If someone could give me some pointers, what would be an applicable path to use instead of `/org/freedesktop/secrets/collect/login` I would be willing to look into adding a patch myself.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7, NixOS, 25.11 (Xantusia), 25.11.20250723.fc02ee7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/vuimuich/.config/nix/nix.conf:/nix/store/pi16yb628q14ls1bxbf5h27dnxc935b0-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/vuimuich/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/vuimuich/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/vuimuich/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ll6frpgs11pcgjxkj7pjw2klahc9rgzh-lix-2.93.2/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/182c2qj20sfspzxcshd6p051qdx3mx5j-source`

### Notify maintainers

@tweber
@tmarkus
@FliegendeWurst

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428545
