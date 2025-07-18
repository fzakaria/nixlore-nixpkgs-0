From: "generic-internet-user" <generic-internet-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux: bluetooth headphones do not play audio
Date: Fri, 18 Jul 2025 19:32:32 +0000
Message-ID: <426467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426467
X-GitHub-Login: generic-internet-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After updating my flake lockfile and rebuilding the system recently, Bluetooth headphones (only experienced w/ one pair, but seems nixpkgs version specific so didn't even bother) connect but do not actually play any sound when using pulseaudio (no idea about pipewire, don't use it (at least not for audio) for... reasons, and that will change) on KDE Wayland (that last part is probably unimportant).

Definitely still worked yesterday when I did a bunch of stuff to my config (don't worry I [branched off](https://gitlab.com/generic-internet-user/nixos-config/-/tree/testing/bt-no-worky?ref_type=heads) to a point before that in order to eliminate those changes as the culprit here) and updated flake.lock in the process; worked fine at least on ` - host os: Linux 6.15.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20250706.1fd8bad`

My config is [here](https://gitlab.com/generic-internet-user/nixos-config), kinda important because there's [some specific pairing script stuff I have going on](https://gitlab.com/generic-internet-user/nixos-config/-/blob/d4677bc3301a963853583fc44bfee340c3a4f0bd/core/desk_home_user.nix#L220) (TL;DR automatically sends VolumeUp commands to the headphones because "absolute volume" stuff, and also disconnect-and-connect-again workaround for Intel BT (which _is_ what this is, to be fair) which might not be needed anymore); really doubt that this is what it is, though (but can try without if so requested.)

### Steps to reproduce
1. Be on `linux` >6.15.4, >6.6.96, >6.12.36, >6.1.143
2. Have bluetoothd running together with pulseaudio (and pipewire back in there for Wayland screen sharing too, preferably with a Plasma Wayland session just to be absolutely sure, and _also_ preferably have an Intel Wifi/BT card because who knows)
3. Connect bluetooth headphones (might not affect all of them, might be hard to reproduce for this reason; mine are `Device 77:77:13:xx:xx:xx JLab Rewind`)
4. Have them (claim to) connect succesfully
5. Try to play audio
6. Nothing actually plays

### Expected behaviour

The audio should have been reproduced as intended on the headphones' end as expected.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Nothing particularly out of place seemed to be in `journalctl -xef` or `dmesg`; will actually provide logs if so requested.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.6-zen1, NixOS, 25.11 (Xantusia), 25.11.20250716.6e98748`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/3abvz230bn897gbja4y653jx152m9fqw-source`
```

### Notify maintainers

- @thoughtpolice
- @TredwellGit
- @K900 
- @Ma27 
- @NeQuissimus
- @alyssais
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
GitHub: https://github.com/NixOS/nixpkgs/issues/426467
