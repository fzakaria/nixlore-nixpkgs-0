From: "muhmud" <muhmud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snyk: Cannot use sbom subcommand: unknown command error
Date: Tue, 14 Oct 2025 08:46:29 +0000
Message-ID: <451904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451904
X-GitHub-Login: muhmud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The latest versions of snyk support the `sbom` subcommand. When trying to run this command using the nix package, I get the following error:
```
$ snyk sbom                                                                                                                                                                                                                                            <<<
Unknown command "sbom"

Run `snyk --help` for a list of available commands.
```
However, running `snyk --help` clearly shows the `sbom` command as being available.

Digging a bit deeper into this, it seems like the nix package is now using what is considered to be the fallback CLI, with snyk npm installs now being a wrapper over a static/dynamically linked binary. Essentially, the nix package definition needs to be updated.

### Steps to reproduce

* Use the `snyk` package
* Run `snyk sbom`

### Expected behaviour

The `snyk sbom` command should not fail

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/7s9kyc4y36v0sv78sqkc1vnl7iizf20y-nix-info
copying path '/nix/store/7s9kyc4y36v0sv78sqkc1vnl7iizf20y-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8-1-MANJARO, Manjaro Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.1`
 - nixpkgs: `/nix/store/b1hmqq7kiy26q08663w45mm6wlrx1nn1-source`
```
### Notify maintainers

@momeemt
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
GitHub: https://github.com/NixOS/nixpkgs/issues/451904
