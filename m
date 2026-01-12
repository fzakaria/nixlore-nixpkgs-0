From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pwvucontrol: gtk4 theming possibly broken along with LEDs
Date: Mon, 12 Jan 2026 21:39:15 +0000
Message-ID: <479501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479501
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I have been sitting on this for a bit since the transition of pwvucontrol from GTK3 to GTk4.  Previously, I was able to apply the usual Adwaita-dark theme setting and the application appeared dark correctly as expected.  Once the GTK4 transition happened some time ago, it has been glaring white ever since, ignoring all theming attempts.  I threw up [this question](https://discourse.nixos.org/t/pwvucontrol-dark-theme-and-leds/73957) over on Discourse hoping someone might have some suggestions, but nothing yet, hence this issue.

I've also never seen the LED functionality working ever, regardless of GTK version.  Although they also don't appear in pavucontrol currently (which does accept my theme settings without issue, for whatever that's worth), so that could be more pipewire/wireplumber related possibly.

### Steps to reproduce

Using the following home manager and NixOS related configuration options, a GTK4 compatible dark theme is not applied to my running version of pwvucontrol:

```
{
  dconf.settings."org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
    gtk-theme = "Adwaita-dark";
  };

  home.sessionVariables = {
    GTK_THEME = "Adwaita:dark";
  };

  gtk = {
    enable = true;
    gtk3.extraConfig.gtk-application-prefer-dark-theme = true;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = true;
  };
}

{
  programs = {
    dconf = {
      enable = true;
      profiles.user.databases = [{
        settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
      }];
    };
  };
}
```

### Expected behaviour

pwvucontrol should apply the specified GTK4 theme

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4, NixOS, 26.05 (Yarara), 26.05.20260111.ffbc9f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ln4j1iqnnzs2ynx2cr88bdh65fmds2aq-source`
```

### Notify maintainers

@Guanran928 @johnrtitor

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479501
