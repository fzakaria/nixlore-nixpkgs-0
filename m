From: "norinorin" <norinorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/undervolt: command fails with equal sign separators
Date: Fri, 28 Nov 2025 05:08:35 +0000
Message-ID: <465836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465836
X-GitHub-Login: norinorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

undervolt service fails to run when using power limits (`p1` and/or `p2`) with the following error:
```sh
undervolt: error: argument -p2/--power-limit-short: expected 2 arguments
```

This is caused by this commit https://github.com/NixOS/nixpkgs/commit/1f4c50ab8116b151fb9a007b2dbf46decd7a1483 which adds equal sign separators to the cli args.

### Steps to reproduce

Minimal code:
```
{
  services.undervolt = {
    enable = true;
    p1 = {
      limit = 95;
      window = 56;
    };
  };
}
```

This translates to `--power-limit-long=95 56` which the utility does not accept.

### Expected behaviour

The `undervolt` utility expects space-separated arguments without the equal sign: `--power-limit-long 95 56`

### Screenshots

_No response_

### Relevant log output

```console
warning: the following units failed: undervolt.service
× undervolt.service - Intel Undervolting Service
     Loaded: loaded (/etc/systemd/system/undervolt.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Fri 2025-11-28 11:51:40 WIB; 1s ago
 Invocation: 9a430e453df142c984be4b4ca751b0ae
    Process: 179586 ExecStart=/nix/store/9508v706112syipr07vdjvgpy3vrjz6l-undervolt-0.4.0/bin/undervolt --cache=-95 --core=-95 --power-limit-long=95 56 --power-limit-short=162 28 --temp=97 --turbo=0 --uncore=-95 (code=exited, status=2)
   Main PID: 179586 (code=exited, status=2)
         IP: 0B in, 0B out
         IO: 828K read, 0B written
   Mem peak: 8.6M
        CPU: 48ms

Nov 28 11:51:40 toaster undervolt[179586]: usage: undervolt [-h] [--version] [-v] [-f] [-r] [--turbo TURBO] [-t TEMP]
Nov 28 11:51:40 toaster undervolt[179586]:                  [--temp-bat TEMP_BAT] [--throttlestop THROTTLESTOP]
Nov 28 11:51:40 toaster undervolt[179586]:                  [--tsindex TSINDEX] [-p1 POWER_LIMIT TIME_WINDOW]
Nov 28 11:51:40 toaster undervolt[179586]:                  [-p2 POWER_LIMIT TIME_WINDOW] [--lock-power-limit]
Nov 28 11:51:40 toaster undervolt[179586]:                  [--core CORE] [--gpu GPU] [--cache CACHE] [--uncore UNCORE]
Nov 28 11:51:40 toaster undervolt[179586]:                  [--analogio ANALOGIO]
Nov 28 11:51:40 toaster undervolt[179586]: undervolt: error: argument -p1/--power-limit-long: expected 2 arguments
Nov 28 11:51:40 toaster systemd[1]: undervolt.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Nov 28 11:51:40 toaster systemd[1]: undervolt.service: Failed with result 'exit-code'.
Nov 28 11:51:40 toaster systemd[1]: Failed to start Intel Undervolting Service.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251124.a320ce8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/mj8s60rh7ramcjvq2ipaks1wxsmzkxh6-source`

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465836
