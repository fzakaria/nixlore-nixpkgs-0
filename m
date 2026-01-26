From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nixos/console:_Unable_to_type_=E2=82=AC_in_TTY?=
Date: Mon, 26 Jan 2026 22:42:46 +0000
Message-ID: <484191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484191
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I use a german keyboard. When try to type `€` in the TTY by pressing `AltGr + e` I get `¤` instead of `€`.
I have set `console.keyMap = "de-latin1";` (neither `de`, nor `de-latin1-nodeadkeys` fix the issue).
I can rule out font issues as I have successfully configured `Lat2-Terminus16` and can see `€` symbols printed (e.g. when I cat a file containing `€`).
It has previously worked under Arch where I have used the same keymap (but perhaps some other config options too)

### Steps to reproduce

0. Buy or have a german keyboard
1. Set `console.keyMap = "de-latin1";`
2. Try to type `€` in TTY by presing `AltGr + e`

### Expected behaviour

I'd expect to get a `€` symbol instead of `¤`

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

If I execute
```
echo -n '<AltGr+e>` | hexdump -C
```
(where `<AltGR + e>` means "pressing `AltGr + e`")
in the TTY I get
```
00000000  c2 a4                                             |..|
00000002
```
If I execute the same command in alacritty under Hyprland I get
```
00000000  e2 82 ac                                          |...|
00000003
```
(which is the correct UTF8 representation of a € sign)

Note:

I am not quite sure, but I think (part of) the issue is that the de keymaps define
```
keycode  18 = +e               +E               currency        
	control	keycode  18 = Control_e       
	shift	control	keycode  18 = Control_e       
	altgr	control	keycode  18 = Control_e       
	altgr	alt	keycode  18 = Meta_e          
```
where `currency` very likely refers to the char I am getting.
Note though that the `dumpkeys` output of a friend (who is running CachyOS) also contains this and on his system `€` in tty works.

Notes/useful commands from debugging that might be useful:
- Keymaps are stored in  `/run/current-system/etc/kbd/keymaps/i386/qwertz` and can be read with zless/zcat
- `localectl status`
- `loadkeys` and `setfont`
- `dumpkeys`
- `systemd-vconsole-setup.service` and it's manpage
- keymap and font are set in `/etc/vconsole`
- This issue might be relevant https://github.com/NixOS/nixpkgs/issues/301419

### System metadata

[~] <> * nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 26.05 (Yarara), 26.05.20260120.80e4adb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/nwl155y14v16b74j1fbc61ryq2dbk5hg-source`

### Notify maintainers

I don't see explicit maintainers, but @doronbehar and @acid-bong have last modified the file.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484191
