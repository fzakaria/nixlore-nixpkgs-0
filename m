From: "nebula-it" <nebula-it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: powershell: colors not working properly
Date: Wed, 11 Mar 2026 21:57:00 +0000
Message-ID: <499049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499049
X-GitHub-Login: nebula-it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Powershell does not have access to full terminal colors since its launched with `TERM` set to `xterm`.

### Steps to reproduce

* Launch powershell (`pwsh`)
* Run `Write-Host "test" -ForegroundColor Cyan` and `Write-Host "test" -ForegroundColor DarkCyan`
* Output from both commands prints in same color

### Expected behaviour

Output from commands should be printed in different colors

### Screenshots

https://github.com/user-attachments/assets/84db9dec-63f5-4b3e-9316-5b4702ec5862

### Relevant log output
```console

```
### Additional context

The root cause is hardcoded `xterm` value [here](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/po/powershell/package.nix#L79C13-L79C24)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.15, NixOS, 26.05 (Yarara), 26.05.20260304.80bdc1e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/4cbg4rsanwlrgpgrw1926lxhy1723k70-source`

### Notify maintainers

@wegank

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499049
