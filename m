From: "WillPower3309" <WillPower3309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bwrap: Unexpected capabilities but not setuid when buildFHSEnv apps run under pam_systemd-based sessions
Date: Thu, 18 Jun 2026 23:24:47 +0000
Message-ID: <533140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533140
X-GitHub-Login: WillPower3309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When systemd starts a service with both `User=` and `PAMName=`, it calls `pam_open_session()` before `setuid()`. The `pam_systemd.so` module sets `PR_SET_KEEPCAPS` while still root, which preserves the full permitted capability set across the subsequent `setuid(user)`. When bwrap's `acquire_privs()` → `has_caps()` sees non-zero permitted caps, it errors — this check exists to catch misconfigured setcap binaries, but `PR_SET_KEEPCAPS` from PAM triggers it spuriously.

Evidence:
- `runuser -u user` (no `pam_systemd`) → bwrap works, capget yields `permitted=0`
- `PAMName=cage` (includes `pam_systemd`) → cage process shows `CapInh != 0` (KEEPCAPS was active), bwrap fails
- Error source: `bubblewrap.c:889-894`:
```c
else if (real_uid != 0 && has_caps ())
    die ("Unexpected capabilities but not setuid, old file caps config?");
```

### Steps to reproduce

The following config is enough to reproduce:
```nix
    services.cage = {
      inherit user;
      enable = true;
      program = "${pkgs.plex-htpc}/bin/plex-htpc";
    };
```

### Expected behaviour

The service works!

### Screenshots

_No response_

### Relevant log output

Failure log:
```console
Jun 18 18:35:13 tv cage[1393]: bwrap: Unexpected capabilities but not setuid, old file caps config?
```

### Additional context

Fix options:
1. bubblewrap: Change `has_caps()` to ignore capabilities that came from `PR_SET_KEEPCAPS` (only reject file-set capabilities via setcap)
2. `pam_systemd`: Don't call `PR_SET_KEEPCAPS` when the caller is a systemd service that will `setuid()` — the capability preservation is unintentional here
3. `buildFHSEnv`: Set `--unshare-user` by default to clear capabilities inside a new user namespace

Workaround:
```nix
{ config, pkgs, lib, ... }: {
  security.wrappers.bwrap = {
    setuid = true;
    owner = "root";
    group = "root";
    source = "${pkgs.bubblewrap}/bin/bwrap";
  };
  nixpkgs.overlays = [
    (final: prev: {
      bubblewrap = prev.bubblewrap.overrideAttrs (old: {
        mesonFlags = (old.mesonFlags or [ ]) ++ [ "-Dsupport_setuid=true" ];
      });
      buildFHSEnv = prev.buildFHSEnv.override {
        bubblewrap = "/run/wrappers";
      };
    })
  ];
}
```

*This issue was RCed with AI*

### System metadata

```txt
$ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
these 7 paths will be fetched (1.7 MiB download, 15.0 MiB unpacked):
  /nix/store/kyz3mm5snbb8998kbkm28jps1phk9509-file-5.47
  /nix/store/zmvllxxx62iys7vpyg020rni3v29bcxi-gnu-config-2024-01-01
  /nix/store/vlq7nnw39j7rwk0pp68w1fcwzpxahm9h-gnumake-4.4.1
  /nix/store/k5akwnrn9x2afaj2va7g4a2zpdim8l43-gnutar-1.35
  /nix/store/ilblcn1dkvzghcr2yk3av6jxn5rk1iqw-patchelf-0.15.2
  /nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux
  /nix/store/xknj6c33cc197s60ry0i69vdkmaizrs1-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/zmvllxxx62iys7vpyg020rni3v29bcxi-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/kyz3mm5snbb8998kbkm28jps1phk9509-file-5.47' from 'https://cache.nixos.org'...
copying path '/nix/store/k5akwnrn9x2afaj2va7g4a2zpdim8l43-gnutar-1.35' from 'https://cache.nixos.org'...
copying path '/nix/store/vlq7nnw39j7rwk0pp68w1fcwzpxahm9h-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ilblcn1dkvzghcr2yk3av6jxn5rk1iqw-patchelf-0.15.2' from 'https://cache.nixos.org'...
copying path '/nix/store/xknj6c33cc197s60ry0i69vdkmaizrs1-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260616.3e41b24`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/j2r11kxv91yl5xqppy3vy84klwxjbz1i-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/533140
