From: "tennysontbardwell" <tennysontbardwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv/ffmpeg: `mpv` fails in checkInstall due to signature issue, fixed by `ffmpeg` overlay
Date: Tue, 14 Apr 2026 22:53:09 +0000
Message-ID: <510121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510121
X-GitHub-Login: tennysontbardwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

It seems as though some `mpv` is the cause of---or victim of---some code signing issue in `aarch64-darwin`

The build log[1] shows that a check of `mpv --version` fails. Manual testing reveals what looks like a code signing issue[2]. Additional signing in `postFixup` of `ffmpeg` fixes the issue and my current work around[3].

[1]

https://gist.github.com/tennysontbardwell/948e727de90a46623c8e82b1f19703eb

[2]

```
~
$ /nix/store/3zybns29b4mzawrzmmpbakjx7z3y17i7-mpv-0.41.0/bin/mpv --help
[1]    98954 killed     /nix/store/3zybns29b4mzawrzmmpbakjx7z3y17i7-mpv-0.41.0/bin/mpv --help

~
$ date
Tue Apr 14 16:46:08 CDT 2026

~
$ /usr/bin/log show --predicate 'process == "kernel"' --style compact --last 10s | rg mpv
2026-04-14 16:46:04.427 Df kernel[0:1b0e56] CODE SIGNING: cs_invalid_page(0x105184000): p=98954[mpv] final status 0x23020200, denying page sending SIGKILL
2026-04-14 16:46:04.427 Df kernel[0:1b0e56] CODE SIGNING: process 98954[mpv]: rejecting invalid page at address 0x105184000 from offset 0x8000 in file "/nix/store/hn58l3pvn5iwq87p6ddp9wsw8ai9dl93-ffmpeg-8.0-lib/lib/libavdevice.62.1.100.dylib" (cs_mtime:1.0 == mtime:1.0) (signed:1 validated:1 tainted:1 nx:0 wpmapped:0 dirty:0 depth:0)
2026-04-14 16:46:04.427 Df kernel[0:1b0e56] mpv[98954] Corpse allowed 1 of 5
```


[3]
```nix
              (final: prev: {
                ffmpeg = prev.ffmpeg.overrideAttrs (old: {
                  postFixup = (old.postFixup or "") + ''
                    for f in "$out"/lib/*.dylib; do
                      if [ -f "$f" ]; then
                        /usr/bin/codesign --force --sign - "$f"
                      fi
                    done
                    if [ -d "$out/bin" ]; then
                      for f in "$out"/bin/*; do
                        if [ -f "$f" ]; then
                          /usr/bin/codesign --force --sign - "$f"
                        fi
                      done
                    fi
                  '';
                });
```

Link to config: https://github.com/tennysontbardwell/public/blob/35bbe384ab2eaa94d12fca471a25f1492d4586bf/dotfiles/nix/.config/nix/flake.nix#L44-L61

### Steps to reproduce

`nix shell 'nixpkgs/nixos-25.11#mpv'` on `aarch64-darwin` produces https://gist.github.com/tennysontbardwell/fb16a40cb8fd828eacb28070bb47d809

### Expected behaviour

The nix build succeeds, and `mpv --version` displays version info.

### Screenshots

_No response_

### Relevant log output

```console
Full nix build log (output of nix log /nix/store/p02xnlblgbwnaglzfv0iamq1mx2gann2-mpv-0.41.0.drv):

https://gist.github.com/tennysontbardwell/948e727de90a46623c8e82b1f19703eb
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.32.4+1`
 - nixpkgs: `/nix/store/g4imqmkxk6ha5ajpb2zwxhrxbzlsgk2g-source`


### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

- `mpv`: @fpletz @globin @SchweGELBin
- `ffmpeg`: @Atemu @jopejoe1 @emilazy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510121
