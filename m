From: "landure" <landure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rofi-rbw: rofi-rbw miss dependency on Typer python library.
Date: Thu, 07 Aug 2025 07:03:56 +0000
Message-ID: <431670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431670
X-GitHub-Login: landure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When launching `rofi` with any show option, rofi crash with a rofi-rbw error (see logs):
```bash
rofi -show drun
```
### Steps to reproduce

Install Rofi using this Home Manager configuration:
```nix
programs.rofi = {
    enable = true;
    # Modes to enable. For custom modes see man 5 rofi-script.
    modes = [
      "drun"
      {
        name = "vaultwarden";
        path = lib.getExe pkgs.rofi-rbw;
      }
    ];
    # List of rofi plugins to be installed.
    plugins = with pkgs; [
      rofi-rbw
    ];

  };
```
Make sure python Typer isn't available due to another program.

### Expected behaviour

rofi run without issue.

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/3bvy9xvamy2bgsfyp1f1fnrd88r6dn2f-rofi-rbw-1.5.1/bin/.rofi-rbw-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/3bvy9xvamy2bgsfyp1f1fnrd88r6dn2f-rofi-rbw-1.5.1/lib/python3.13/site-packages/rofi_rbw/__main__.py", line 5, in main
    RofiRbw().main()
    ~~~~~~~^^
  File "/nix/store/3bvy9xvamy2bgsfyp1f1fnrd88r6dn2f-rofi-rbw-1.5.1/lib/python3.13/site-packages/rofi_rbw/rofi_rbw.py", line 22, in __init__
    self.active_window = self.typer.get_active_window()
                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/3bvy9xvamy2bgsfyp1f1fnrd88r6dn2f-rofi-rbw-1.5.1/lib/python3.13/site-packages/rofi_rbw/typer/noop.py", line 14, in get_active_window
    raise NoTyperFoundException()
rofi_rbw.typer.typer.NoTyperFoundException: Could not find a valid way to type characters. Please check the required dependencies.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0-44-generic, Ubuntu, 24.04.2 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs-24.11"`
 - nixpkgs: `/nix/store/wcfy25bfzwzilxrgbpj4m27w7x08ryd3-nixpkgs/nixpkgs`

### Notify maintainers

@equirosa @dit7ya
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
GitHub: https://github.com/NixOS/nixpkgs/issues/431670
