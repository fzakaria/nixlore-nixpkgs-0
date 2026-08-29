From: "ilovelinux" <ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autorandr: autorandr profile configuration fails if mode is not set
Date: Sat, 29 Aug 2026 11:55:23 +0000
Message-ID: <557674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557674
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When an autorandr profile is created:
- With multiple monitors
- Without `mode`
 
autorandr crashes.


### Steps to reproduce

```nix
{
  services.autorandr = {
    enable = true;
    matchEdid = true;
    profiles = {
      "standalone" = {
        fingerprint = {
          eDP1 = "XXX";
        };
      };
      "home" = {
        fingerprint = {
          eDP1 = "XXX";
          HDMI-1 = "YYY";
        };
        config = {
          eDP1 = {
            primary = true;
            scale = {
              x = 1.25;
              y = 1.25;
            };
            position = "1920x144";
          };
          HDMI-1 = {
            enable = true;
          };
        };
      };
    };
  };
}
```

Then, trigger the autorand servie or run it by hand:
```console
$ autorandr --dry-run --load home
Failed to apply profile 'home' (line 872; /nix/store/823acb9lx8v94si853gwwmim8knlhy7c-autorandr-1.15/bin/.autorandr-wrapped):
  'mode'
This appears to be a bug. Please help improving autorandr by reporting it upstream:
https://github.com/phillipberndt/autorandr/issues
Please attach the output of `xrandr --verbose` to your bug report if appropriate.
```

> [!NOTE]
> Apparently, that's not an issue with the `standalone` profile, which has only one monitor.

### Expected behaviour

- `mode` should be required under certain conditions (my guess is that it's needed only on multi-monitor setups)

### Screenshots

_No response_

### Relevant log output

```console
$ systemctl status autorandr -n 13
○ autorandr.service - Autorandr execution hook
     Loaded: loaded (/etc/systemd/system/autorandr.service; enabled; preset: ignored)
     Active: inactive (dead)

Aug 29 13:38:31 nixos systemd[1]: Starting Autorandr execution hook...
Aug 29 13:38:32 nixos autorandr[75605]: home: renaming display eDP1 to eDP-1
Aug 29 13:38:32 nixos autorandr[75605]: Failed to apply profile 'home' (line 872; /nix/store/823acb9lx8v94si853gwwmim8knlhy7c-autorandr-1.15/bin/.autorandr-wrapped):
Aug 29 13:38:32 nixos autorandr[75605]:   'mode'
Aug 29 13:38:32 nixos autorandr[75605]: This appears to be a bug. Please help improving autorandr by reporting it upstream:
Aug 29 13:38:32 nixos autorandr[75605]: https://github.com/phillipberndt/autorandr/issues
Aug 29 13:38:32 nixos autorandr[75605]: Please attach the output of `xrandr --verbose` to your bug report if appropriate.
Aug 29 13:38:32 nixos autorandr[75605]: autorandr running as user user (started from batch instance)
Aug 29 13:38:32 nixos autorandr[75605]: home (detected)
Aug 29 13:38:32 nixos autorandr[75605]: standalone
Aug 29 13:38:32 nixos autorandr[75604]: Running autorandr as user for display :0
Aug 29 13:38:32 nixos systemd[1]: autorandr.service: Deactivated successfully.
Aug 29 13:38:32 nixos systemd[1]: Finished Autorandr execution hook.
$ cat -n /nix/store/823acb9lx8v94si853gwwmim8knlhy7c-autorandr-1.15/bin/.autorandr-wrapped
[...]
   872          match = re.search("[0-9]{3,}x[0-9]{3,}", output.options["mode"])
[...]
```

### Additional context

[Upstream reflink](https://github.com/phillipberndt/autorandr/blob/1fe0b7eb4c15c59658b64458011cdfac66e3005f/autorandr.py#L871)

Related to:
- https://github.com/phillipberndt/autorandr/issues/305
- https://github.com/nix-community/home-manager/issues/9874 (despite nixpkgs being unrelated to home-manager, the configuration code looks identical)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.11 (Zokor), 26.11.20260826.9fbb54b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ww3132d3ajq53n9xx2s8mic73jk91j4r-source`

### Notify maintainers

@Alexnortung 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/557674
