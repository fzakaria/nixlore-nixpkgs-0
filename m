From: "httpdev" <httpdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webex: screen sharing broken/black screen
Date: Tue, 03 Nov 2026 18:16:19 +0000
Message-ID: <582773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582773
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Current webex client adds screen sharing support, but the shared screen is always black because webex can't find libpipewire.

The problem is the bundled opt/Webex/lib/libappshare.so, which hard-codes dlopen search paths to
```
/usr/lib64/libpipewire-0.3.so{,.0,.1}
/usr/lib/x86_64-linux-gnu/libpipewire-0.3.so{,.0,.1}
```
Both don't exist on NixOS.

This overlay solves the problem by hacking the binaries to remove the absolute paths, and then injecting libpipewire into the rpath.

```
{ pkgs, ... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      webex = pkgs.webex.overrideAttrs (old: {
        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ final.perl ];

        postFixup = (old.postFixup or "") + ''
          so="$out/opt/Webex/lib/libappshare.so"

          # "/usr/lib64/libpipewire-0.3.so.0\0" -> "libpipewire-0.3.so.0\0\0..."
          # Same byte length, so no offsets inside the binary change.
          perl -0777 -pi -e '
            s{/usr/lib(?:64|/x86_64-linux-gnu)/(libpipewire-0\.3\.so[.0-9]*)\0}
             {$1 . ("\0" x (length($&) - length($1)))}ge
          ' "$so"

          if grep -q '/usr/lib[^ ]*libpipewire' "$so"; then
            echo "webex: libpipewire path patch did not apply to libappshare.so" >&2
            echo "webex: run: strings -t x $so | grep -iE 'pipewire|/usr/lib'" >&2
            exit 1
          fi

          # Let the bare soname resolve to the system PipeWire (matches the running daemon).
          patchelf --add-rpath "${final.lib.makeLibraryPath [ final.pipewire ]}" "$so"
        '';
      });
    })
  ];
}

```

### Steps to reproduce

1. start webex
2. log in
3. start a meeting, for example in the personal space
4. click "share" at the bottom
5. select screen
6. shared screen is black

### Minimal reproducer

```nix

```

### Expected behaviour

shared screen should not be black

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.05 (Yarara), 26.05.20260812.9f78f44`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/g7zjvyb4yam5yrjkgf3p6z63rmyqjcmj-source`

### Notify maintainers

@uvNikita 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/582773
