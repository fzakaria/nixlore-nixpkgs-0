From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: deluge: No module named pkg_resources
Date: Fri, 10 Jul 2026 23:48:12 +0000
Message-ID: <540545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540545
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`deluged` fails to start due to missing `pkg_resources`.

### Steps to reproduce
```
$ cat flake.nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system} = {
        default = pkgs.deluge;
        deluge = pkgs.deluge;
        setuptools = pkgs.python3Packages.setuptools;
      };

      apps.${system}.deluged = {
        type = "app";
        program = "${pkgs.deluge}/bin/deluged";
      };
    };
}
$ nix run '.#deluge'
Traceback (most recent call last):
  File "/nix/store/jdjbrycfw9azf0a75hqxh500nn2hchvr-python3.14-deluge-gtk-2.2.0/bin/..deluge-gtk-wrapped-wrapped", line 9, in <module>
    sys.exit(start())
             ~~~~~^^
  File "/nix/store/jdjbrycfw9azf0a75hqxh500nn2hchvr-python3.14-deluge-gtk-2.2.0/lib/python3.14/site-packages/deluge/ui/gtk3/__init__.py", line 63, in start
    Gtk().start()
    ~~~~~~~~~~~^^
  File "/nix/store/jdjbrycfw9azf0a75hqxh500nn2hchvr-python3.14-deluge-gtk-2.2.0/lib/python3.14/site-packages/deluge/ui/gtk3/__init__.py", line 44, in start
    from .gtkui import GtkUI
  File "/nix/store/jdjbrycfw9azf0a75hqxh500nn2hchvr-python3.14-deluge-gtk-2.2.0/lib/python3.14/site-packages/deluge/ui/gtk3/gtkui.py", line 61, in <module>
    from .pluginmanager import PluginManager
  File "/nix/store/jdjbrycfw9azf0a75hqxh500nn2hchvr-python3.14-deluge-gtk-2.2.0/lib/python3.14/site-packages/deluge/ui/gtk3/pluginmanager.py", line 12, in <module>
    import deluge.pluginmanagerbase
  File "/nix/store/jdjbrycfw9azf0a75hqxh500nn2hchvr-python3.14-deluge-gtk-2.2.0/lib/python3.14/site-packages/deluge/pluginmanagerbase.py", line 16, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
Claude Opus 4.8 was used to build POC.

### Expected behaviour

not crash

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.11 (Zokor), 26.11.20260629.b5aa0fb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.21.1) 2.34.7`
 - nixpkgs: `/nix/store/w8w3fia26p35xays42lixahnzigsl8dv-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540545
