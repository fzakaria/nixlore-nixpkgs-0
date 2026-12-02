From: "dastarruer" <dastarruer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: waytator: Crashes when opening menus
Date: Wed, 02 Dec 2026 22:56:52 +0000
Message-ID: <596842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596842
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When annotating a screenshot, clicking the button to change color crashes the app. Also clicking the button to change save path does the same thing. 

### Steps to reproduce

- Run `waytator --screenshot --notify`
- Click edit when dbus notification pops up
- Click button to change color

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.waytator;
    };
}
```

### Expected behaviour

Color menu is supposed to open without crashing waytator

### Screenshots

_No response_

### Relevant log output

```console
(waytator:938638): GLib-GIO-CRITICAL **: 18:49:59.251: g_settings_schema_source_lookup: assertion 'source != NULL' failed

(waytator:938638): GLib-GIO-ERROR **: 18:50:04.679: No GSettings schemas are installed on the system
fish: Job 1, ', waytator --screenshot --notify' terminated by signal SIGABRT (Abort)
```

### Additional context

Logs probably show the exact issue. I assume either there's something I need to add to my system or it's a packaging error. Not sure so here we are

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.6-cachyos, NixOS, 27.05 (Axolotl), 27.05.20261129.e713fda`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/br706si4f8pzjms39n16gnwfbr6qmika-source`

### Notify maintainers

@74k1 @reo101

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
GitHub: https://github.com/NixOS/nixpkgs/issues/596842
