From: "fooness" <fooness@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/config/i18n: unsupported locales detected: "C"
Date: Mon, 03 Nov 2025 11:19:58 +0000
Message-ID: <458078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458078
X-GitHub-Login: fooness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`nixos rebuild […]` fails with the following configuration:

```nix
    i18n = {
      defaultLocale = "en_US.UTF-8";

      #extraLocales = [ "C" ]; # NOTE: I also tried enabling this option

      extraLocaleSettings = {
        LC_COLLATE = "C";
        LC_MESSAGES = "C";
        LC_TIME = "C";
      };
    };
```

I also tried configurations like:

```nix
    i18n = {
      defaultLocale = "en_US.UTF-8";

      extraLocales = [ "C.ANSI_X3.4-1968" ];

      extraLocaleSettings = {
        LC_COLLATE = "C";
        LC_MESSAGES = "C";
        LC_TIME = "C";
      };

      localeCharsets = {
        LC_COLLATE = "ANSI_X3.4-1968";
        LC_MESSAGES = "ANSI_X3.4-1968";
        LC_TIME = "ANSI_X3.4-1968";
      };
    };
```

### Steps to reproduce

1. configure locales as described above
2. `nixos-rebuild test […]`

### Expected behaviour

It should be possible to set `C` (or `POSIX`) as locale.

### Screenshots

_No response_

### Relevant log output

```console
[…]
Error: unsupported locales detected:
C \
C/UTF-8
You should choose from the list above the error.
error: Cannot build '/nix/store/fxsby52p7d3rdxycqgqgx2ymrpfswa8g-glibc-locales-2.40-66.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/[…]-glibc-locales-2.40-66
error: Cannot build '/nix/store/qmlh4w1lzicp5hn2nj7ybcabggn97aqn-nixos-system-nixos-25.11.20251031.2fb006b.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/[…]-nixos-system-nixos-25.11.20251031.2fb006b
```

### Additional context

I do **not** want to set `C.UTF-8`, I want to use `C` (or `POSIX`).

How can I achive this besides manually/imperatively settings these locales (which, by the way, works).

### System metadata

`nix-shell -p nix-info --run "nix-info -m"`
 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.56, NixOS, 25.11 (Xantusia), 25.11.20251031.2fb006b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/xjjq52iwslhz6lbc621a31v0nfdhr5ks-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458078
