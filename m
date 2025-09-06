From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: canon-cups-ufr2: error when processing prints
Date: Sat, 06 Sep 2025 09:42:22 +0000
Message-ID: <440634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440634
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When sent a job, some intermediate step fails on the host, resulting in the printer not receiving any instruction.

### Steps to reproduce

```
config = {
    hardware = {
      printers = {
        ensurePrinters = [
          {
            name = "MyPrinter";
            location = "PrinterPlace";
            deviceUri = "socket://myprinter.mydomain.internal:9100";
            model = "CNRCUPSIR1025ZK.ppd";
            ppdOptions = {
              Duplex = "DuplexNoTumble";
              PageSize = "A4";
            };
          }
        ];
      };
    };
    services = {
      printing = {
        drivers = [
          pkgs.canon-cups-ufr2
        ];
      };
    };
};
```
...then print something (e.g. CUPS test page) while keeping an eye on `journalctl -f`


### Expected behaviour

The printer prints, or at least gets the instructions

### Screenshots

_No response_

### Relevant log output

```console
[Job 1] src = libcanon_pdlwrapper.c, line = 514, err = 0¥nINFO: cfFilterGhostscript: Processing page 2...
```

### Additional context

I do realize the issue is "narrow", feel free to ask me for any additional information or testing.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4, NixOS, 25.11 (Xantusia), 25.11.20250902.d0fc308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/8vfhnwmmzqqzy97q9c5m4bzyaqqf63zy-source`

### Notify maintainers

@lluchs 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440634
