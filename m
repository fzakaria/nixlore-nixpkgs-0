From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-desktop-portal-wlr: Depends on one of [wmenu, wofi, rofi, bemenu]
Date: Tue, 16 Dec 2025 04:34:22 +0000
Message-ID: <471244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471244
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When trying to use pipewire screen capture in obs-studio the program is missing for dmenu. See [this](https://github.com/emersion/xdg-desktop-portal-wlr/blob/e1d5d16f0e064a0b788c5d70c11461b15ee7a4af/src/screencast/chooser.c#L223) code.

I figured this out by running xdg-desktop-portal-wlr's service with debug mode enabled.

```nix
    systemd.user = {
      services = {
        xdg-desktop-portal-wlr = {
          serviceConfig = {
            ExecStart = [ "" "${pkgs.xdg-desktop-portal-wlr}/libexec/xdg-desktop-portal-wlr -l DEBUG" ];
          };
        };
      };
    };
```

Then I fixed the issue with this overlay:

```nix
        xdg-desktop-portal-wlr = prev.xdg-desktop-portal-wlr.overrideAttrs (oldAttrs: {
          nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ prev.makeWrapper ];
          buildInputs = oldAttrs.buildInputs ++ [ prev.wmenu ];
          postInstall = ''
            ${oldAttrs.postInstall or ""}
            wrapProgram $out/libexec/xdg-desktop-portal-wlr \
              --prefix PATH : ${lib.makeBinPath [ prev.wmenu ]}
          '';
        });
```

### Steps to reproduce

1. Configure xdg-desktop-portal-wlr in sway, any other wlroots based window manager should reproduce it as well

This is how I have it configured

```nix
  xdg = {
    autostart.enable = true;
    portal = {
      config.common.default = "gtk";
      enable = true;
      wlr.enable = true;
      extraPortals = with pkgs; [ xdg-desktop-portal-gtk ];
    };
  };
```

2. Install and start obs-studio
3. Add a pipewire screen capture source to the sources panel using the + button
4. Click "open selector"
5. Nothing happens

### Expected behaviour

It would open a dmenu selector

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.12-xanmod1, NixOS, 26.05 (Yarara), 26.05.20251215.9792f74`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20251214-dev_0ebb1c5
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/codebam/.config/nix/nix.conf:/nix/store/x3s20rr3gs7q24zdvkl1x8qni5s0d39v-stylix-kde-config/nix/nix.conf:/home/codebam/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/codebam/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/codebam/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/codebam/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/byafnmhz18448p8n3zy9ifrbb5yablvl-lix-2.95.0-pre20251214-dev_0ebb1c5/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/51sg0f15s41xci855a69wmhhdgi1dz6s-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/471244
