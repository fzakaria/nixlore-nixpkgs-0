From: "jamesla" <jamesla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zellij: nix to kdl parser broken when trying to use programs.zellij.settings
Date: Thu, 18 Sep 2025 20:03:43 +0000
Message-ID: <444111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444111
X-GitHub-Login: jamesla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am trying to write a zellij config using the programs.zellij.settings object which takes a nix config and then converts it to the zellij config syntax automatically.

I am trying to essentially create the following config but in nix
```
keybinds {
    normal {
        bind "Ctrl H" { MoveFocus "Left"; }
        bind "Ctrl L" { MoveFocus "Right"; }
    }
}
```

I have attempted the following, which works:
```nix
keybinds = {
  normal = {
    bind = { _args = ["Ctrl h"]; MoveFocus = ["Left"]; };
  };
};
```

However as soon as I add my second binding it breaks as nix object appear to want unique keys (duplicate bind key):
```nix
keybinds = {
  normal = {
    bind = { _args = ["Ctrl h"]; MoveFocus = ["Left"]; };
    bind = { _args = ["Ctrl l"]; MoveFocus = ["Right"]; };
  };
};
```

and throws the error  error: attribute 'bind._args' already defined

The docs (here)[https://mynixos.com/home-manager/option/programs.zellij.settings]has a getting started example that also appears to be broken there example config doesn't parse into a valid zellij config either.

As you can see it's not following the `_children` property convention and actually rendering it and it's also adding `-` My best guess is that the nix to kdl parser is broken.
```
keybinds {
        pane {
                _children {
                        - {
                                bind "e" {
                                        _children {
                                                - {
                                                        TogglePaneEmbedOrFloating {

                                                        }
                                                }
                                                - {
                                                        SwitchToMode "locked" {

                                                        }
                                                }
                                        }
                                }
                        }
                        - {
                                bind "left" {
                                        MoveFocus "left"
                                }
                        }
                }
        }
}
```

Does anybody know how I can achieve my desired config output via a valid nix object?

### Steps to reproduce

```nix
programs.zellij = {
  enable = true;
  settings = {
    keybinds = {
    normal = {
      bind = { _args = ["Ctrl h"]; MoveFocus = ["Left"]; };
      bind = { _args = ["Ctrl l"]; MoveFocus = ["Right"]; };
    };
  }; 
};
```

### Expected behaviour

it should render a valid zellij config

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.20250421.9684b53`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/52hnnvpyni1n79ra4rqxdcswmd2w3823-source`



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
GitHub: https://github.com/NixOS/nixpkgs/issues/444111
