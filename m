From: "meir" <meir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma-bigscreen: black screen with cursor after loading screen
Date: Thu, 22 Oct 2026 17:53:31 +0000
Message-ID: <577476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577476
X-GitHub-Login: meir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When choosing plasma-bigscreen as the session and logging in, plasma-bigscreen shows its loading screen, but right after it shows a black screen with just a cursor.
It does show a blue glow when the cursor is in the top left and when pressing the power button it shows the power options.

Running nixos 26.05 but imported 26.11/unstable as an overlay to use plasma-bigscreen.

### Steps to reproduce

```nix
{ pkgs, ... }:
let
  user = "user";
in
{
  environment.systemPackages = with pkgs.unstable; [
    kdePackages.kdeconnect-kde
    kdePackages.plasma-bigscreen
  ];

  services = {
    xserver.enable = false;
    displayManager.gdm = {
      enable = true;
    };
    displayManager = {
      autoLogin = {
        enable = false;
        inherit user;
      };
      defaultSession = "plasma-bigscreen-wayland";
    };
    displayManager.sessionPackages = [
      pkgs.unstable.kdePackages.plasma-bigscreen
    ];
    desktopManager.plasma6 = {
      enable = true;
    };
  };
  qt.enable = true;
}
```

- Select session `plasma-bigscreen-wayland` in greeter.
- Log in on user.
- Wait for plasma-bigscreen loading screen to finish.
- Result in a black screen.

### Minimal reproducer

```nix

```

### Expected behaviour

Expected plasma-bigscreen home to be visible after the loading screen.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0-rc5-cachyos, NixOS, 26.05 (Yarara), 26.05.20261013.a033e66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/mcw86k11xl4bnd6mhb7b93l34kxr13lz-source

### Notify maintainers

@K900 @NickCao @SuperSandro2000 @FRidh @LunNova @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/577476
