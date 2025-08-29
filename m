From: "EliteAMDGamer" <EliteAMDGamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.xserver.desktopManager.pantheon.enable: Causing missing font on login screen.
Date: Fri, 29 Aug 2025 19:12:11 +0000
Message-ID: <438353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438353
X-GitHub-Login: EliteAMDGamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When having `services.xserver.desktopManager.pantheon.enable ` set to true with   `services.xserver.displayManager.lightdm.enable = true;`
`services.xserver.displayManager.lightdm.greeters.pantheon.enable = true;`
also set to true it causes lightdm to lose its ability to render fonts. They end up as empy [] boxes. 

With  `services.xserver.desktopManager.pantheon.enable ` set to false lightdm displays correctly. Showing the fonts as they should be.

I would be happy to give logs if there is a way to do so.

### Steps to reproduce

Have a non pantheon system such as kde. Set:
```
services.displayManager.sddm.enable = false;
services.pantheon.apps.enable = true;
services.xserver.desktopManager.pantheon.enable = true;
services.xserver.displayManager.lightdm.greeters.pantheon.enable = true;
services.xserver.displayManager.lightdm.enable = true;
```
rebuild then reboot or logout. 

### Expected behaviour

Show login screen with font  displayed. 

### Screenshots

![Image](https://github.com/user-attachments/assets/4947f8e8-58e5-4897-8bba-da34835879e8)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 >nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-rc3-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250828.dfb2f12`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/4hm8lf740i8qvyg5pzdqfm0rpshwb7vn-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/438353
