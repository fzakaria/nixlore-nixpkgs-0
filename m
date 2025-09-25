From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cinnamon-settings-daemon: Unmaintained xklavier dependency - also cinnamon-control-center - causes warnings
Date: Thu, 25 Sep 2025 10:09:21 +0000
Message-ID: <445996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445996
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

xklavier is deprecated and unmaintained with no intention of reviving it. see  - https://www.freedesktop.org/wiki/Software/LibXklavier/

it is currently a [dependency of cinnamon-control-center](https://github.com/NixOS/nixpkgs/blob/d5ef108dc5bae4b635e3384cb465515f614aef60/pkgs/by-name/ci/cinnamon-control-center/package.nix#L18) and of cinnamon-settings-daemon


### Steps to reproduce

follow instructions on wconfigure nixos with 

```
  services.xserver = {
    enable = true;
    desktopManager.cinnamon.enable = true;
    xkb.options= "ctrl:swapcaps";
  };
  console.useXkbConfig = true;
  services.cinnamon.apps.enable = true;
```

as per instructions on wiki



### Expected behaviour

unmaintained software should not be installed unless explicitly demanded, with a warning even then.

### Screenshots

_No response_

### Relevant log output

```console
Sep 25 10:28:58 kinga cinnamon-settings-daemon-keyboard.desktop[2028]: ![1758792538,000,xklavier_evt_xkb.c:xkl_xkb_process_x_event/]         ATTENTION! Currently cached group 1 is not equal to the current group from the event: 0
```

### Additional context

I found this while researching the log message. There are some related, closed bugs on other distributions from a few years ago which say that the same message was caused by old software versions. 

### System metadata

mikedlr@kinga:~/dev/nixpkgs$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.11 (Xantusia), 25.11pre864611.554be6495561`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/bjdrm6ka357kbpa38pir9ck90vgyd82j-nixos/nixos`


### Notify maintainers

@bobby285271 
@mkg20001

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445996
