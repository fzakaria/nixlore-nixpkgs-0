From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thinkfan: Unable to locate executable 'sleep'
Date: Sun, 02 Nov 2025 11:01:14 +0000
Message-ID: <457772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457772
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

thinkfan-sleep.service is failing on suspend with 
```bash
Nov 02 01:56:32 sabbath (sleep)[51579]: thinkfan-sleep.service: Unable to locate executable 'sleep': No such file or directory
Nov 02 01:56:32 sabbath (sleep)[51579]: thinkfan-sleep.service: Failed at step EXEC spawning sleep: No such file or directory
Nov 02 01:56:32 sabbath systemd[1]: thinkfan-sleep.service: Main process exited, code=exited, status=203/EXEC
Nov 02 01:56:32 sabbath systemd[1]: thinkfan-sleep.service: Failed with result 'exit-code'.
Nov 02 01:56:32 sabbath systemd[1]: Failed to start Notify thinkfan of imminent sleep.
```

The service in question comes from the thinkfan package and looks like this on the failing machine
```bash
> systemctl cat thinkfan-sleep.service
# /etc/systemd/system/thinkfan-sleep.service
[Unit]
Description=Notify thinkfan of imminent sleep
Before=sleep.target

[Service]
Type=oneshot
ExecStart=/nix/store/fzh6l9pcxmfawl204c2nsw4pzpj3k5cz-procps-4.0.4/bin/pkill -x -pwr thinkfan
# Hack: Since the signal handler races with the sleep, we need to delay a bit
ExecStart=sleep 1

[Install]
WantedBy=sleep.target

# /nix/store/phb2748ikm4rj1p20qrcd85wfs9z6ns9-system-units/thinkfan-sleep.service.d/overrides.conf
[Unit]

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/vmv66p70gxldwxnd8d386kmyj6v7fi2r-glibc-locales-2.40-66/lib/locale>
Environment="PATH=/nix/store/00bc157nm93q5fjz551fwk60ihlbilvj-coreutils-9.7/bin:/nix/store/wq1cxh4s8rz8v>
Environment="TZDIR=/nix/store/jf2x6y1rd5grkhjz7yxjkyc6zylkr50v-tzdata-2025b/share/zoneinfo"

[Install]
WantedBy=sleep.target
```


### Steps to reproduce

```
> cat $(nix eval --raw nixpkgs#thinkfan.src)/rcscripts/systemd/thinkfan-sleep.service
[Unit]
Description=Notify thinkfan of imminent sleep
Before=sleep.target

[Service]
Type=oneshot
ExecStart=/usr/bin/pkill -x -pwr thinkfan
# Hack: Since the signal handler races with the sleep, we need to delay a bit
ExecStart=sleep 1

[Install]
WantedBy=sleep.target
```

Presently only `pkill` is substituted 

### Expected behaviour

service executes without an error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Workaround:

```nix
(final: prev: {
  thinkfan = prev.thinkfan.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      substituteInPlace rcscripts/systemd/thinkfan-sleep.service \
        --replace-fail "ExecStart=sleep " "ExecStart=${prev.lib.getExe' prev.coreutils "sleep"} "
    '';
  });
})
```

### System metadata

> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.2, NixOS, 25.11 (Xantusia), 25.11.20251015.544961d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/rcsmdj802sk3w9l8m0b0bvdy0jiw2wgr-source`

### Notify maintainers

@domenkozar @rnhmjoj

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
GitHub: https://github.com/NixOS/nixpkgs/issues/457772
