From: "ghyde" <ghyde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nss/nss_latest: Programs not installing
Date: Mon, 12 Jan 2026 18:45:55 +0000
Message-ID: <479445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479445
X-GitHub-Login: ghyde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

After installing the `nss` or `nss_latest` packages, the tools/programs are not installed. The NixOS package appears to only install the library files.

When I search the NixOS Packages for `modutil`, the [results](https://search.nixos.org/packages?channel=25.11&show=nss_latest&query=modutil) lists all of the programs provided by `nss` and `nss_latest`. However, these programs are not actually installed.

I've tried both the `nss` and `nss_latest` packages. I've also tried installing them using a `configuration.nix` and `nixos-rebuild build flake .; reboot`, as well as `nix-shell -p nss_latest`. Neither option provides the tools.

### Steps to reproduce

Create a shell with the `nss_latest` package installed:
`nix-shell -p nss_latest`

Inside the nix-shell, run the following commands and receive the resulting error message:
```
$ certutil
bash: certutil: command not found

$ modutil
bash: modutil: command not found

```

### Expected behaviour

Programs like `modutil` and `certutil` to be installed when the package is installed.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4, NixOS, 25.11 (Xantusia), 25.11.20260110.d030887`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/6jpqizx7l0z36vsz4zvmqyafbd77w0g8-source`

### Notify maintainers

@mweinelt @ajs124 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479445
