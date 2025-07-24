From: "KainAlive" <KainAlive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?COSMIC_Desktop:_Panel_and_Bar_do_not_show_some_icons_when_using?= =?utf-8?q?_the_COSMIC_icon_pack=E2=80=94no_icons_for_COSMIC_apps_appear_w?= =?utf-8?q?hen_using_another_icon_pack?=
Date: Thu, 24 Jul 2025 09:42:25 +0000
Message-ID: <428005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428005
X-GitHub-Login: KainAlive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I already reported the same issue to [the upstream cosmic-epoch repo](https://github.com/pop-os/cosmic-epoch/issues/2057), but I'm not sure whether this is a cosmic error or a packaging error, so I wanted to report it here as well.

 All COSMIC apps show gray cogs instead of icons in the dock and app launcher. When using the COSMIC icon pack, this also applies to most other apps. When switching to another icon pack (like Papyrus), icons for most non-COSMIC apps return, but apps like COSMIC Files, COSMIC Settings, etc., only show the gray cog icon.

In the panel, icons for notifications, Bluetooth, battery, and tiling are completely blank (they occupy the space but show no icons). The same goes for the "Launcher," "Workspaces," and "Applications" buttons in the dock.

This happens with the official COSMIC package from nixpkgs and with the [cosmic flake by lilyinstarlight](https://github.com/lilyinstarlight/nixos-cosmic).

It did not happen the first time I installed COSMIC about six months ago, but since then, I have faced this exact problem. 

### Steps to reproduce

Install the cosmic desktop using the official package or the  [cosmic flake by lilyinstarlight](https://github.com/lilyinstarlight/nixos-cosmic).

This is my current setup:
```nix
{pkgs, ...}: {
  services.desktopManager.cosmic = {
    enable = true;
    xwayland.enable = true;
  };

  services.displayManager.cosmic-greeter.enable = true;
}
```

### Expected behaviour

 Icons should render correctly.

### Screenshots

## Icons not rendering correctly in the panel
![Image](https://github.com/user-attachments/assets/c8ef3166-7e9e-4812-a13b-24571b63ce8c)

## Icons not rendering correctly in the dock
![Image](https://github.com/user-attachments/assets/66d13a43-27dd-43bb-8585-4935a3db9952)

## Icons not rendering correctly in the application drawer
![Image](https://github.com/user-attachments/assets/f6b4dd15-2b72-4f69-9f56-bd8fc0fa2959)

## Icons rendering correctly when using another application drawer like fuzzel

![Image](https://github.com/user-attachments/assets/e4724959-834e-405f-a7fa-e6879f01848d)

(Sorry for the bad images, but cosmic-screenshot crashes currently, so I have to take a photo of my monitor.)

### Relevant log output

```console

```

### Additional context

I also tried with the stable branch, but the issue persists.
A friend of mine also tried, but he does not have any of there problems.
My guess is that an old installation did not remove some relevant files and thus, the package does not install correctly, but I really don't know whats going on.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.6-zen1, NixOS, 25.11 (Xantusia), 25.11.20250719.c87b95e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/182c2qj20sfspzxcshd6p051qdx3mx5j-source`

### Notify maintainers

@NixOS/cosmic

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
GitHub: https://github.com/NixOS/nixpkgs/issues/428005
