From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: formats.libconfig: lists are enclosed in parentheses instead of brackets
Date: Wed, 28 Jan 2026 12:32:59 +0000
Message-ID: <484713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484713
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

started since #480156 got merged. Picom doesn't recognize values in `()` as lists

before:
```libconfig
active-opacity=1.000000;
backend="xrender";
fade-delta=10;
fade-exclude=[  ];
fade-in-step=0.028000;
fade-out-step=0.030000;
fading=false;
inactive-opacity=1.000000;
opacity-rule=[  ];
shadow=true;
shadow-exclude=[ "override_redirect = true && !window_type = 'notification' && !class_g = 'Rofi'" , "_GTK_FRAME_EXTENTS@:c" ];
shadow-offset-x=-15;
shadow-offset-y=-15;
shadow-opacity=0.750000;
vsync=true;
wintypes:{ dropdown_menu={ opacity=1.000000; }; popup_menu={ opacity=1.000000; }; };
```
after (added newlines for readability):
```libconfig
active-opacity=1.0;
backend="xrender";
fade-delta=10;
fade-exclude=();
fade-in-step=0.028;
fade-out-step=0.03;
fading=false;
inactive-opacity=1.0;
opacity-rule=();
shadow=true;
shadow-exclude=("override_redirect = true && !window_type = 'notification' && !class_g = 'Rofi'", "_GTK_FRAME_EXTENTS@:c");
shadow-offset-x=-15;
shadow-offset-y=-15;
shadow-opacity=0.75;
vsync=true;
wintypes={
  dropdown_menu={opacity=1.0;};
  popup_menu={opacity=1.0;};
};
```

### Steps to reproduce

1. add `services.picom.enable = true;` and rebuild
2. see `result/etc/systemd/user/picom.service`
3. see the config from the command
4. list values are enclosed in parens instead of brackets

### Expected behaviour

lists should be in brackets

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

no idea about the format, but lists and arrays for some reason are treated differently: https://github.com/NixOS/nixpkgs/blob/bfc1b8a4574108ceef22f02bafcf6611380c100d/pkgs/pkgs-lib/formats/libconfig/src/src/main.rs#L218-L233

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 26.05 (Yarara), 26.05.20260126.bfc1b8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/12azrzlywd7jmsg1q9n4dpqqgb33p2wl-source`



### Notify maintainers

@h7x4 @ckiee 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/484713
