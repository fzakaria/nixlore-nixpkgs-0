From: "msackman" <msackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go: go 1.25.3 builds broken binaries with -race
Date: Fri, 14 Nov 2025 10:59:33 +0000
Message-ID: <461539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461539
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`go build -race` produces broken binaries that do not run. This does not occur with the stable package (1.24.9).

### Steps to reproduce
```shell
# mkdir /tmp/foo
# cd /tmp/foo
# go mod init foo.com
# cat > main.go <<END
package main

import "fmt"

func main() {
  fmt.Println("Hello World")
}
END
# go build -race
# ./foo.com
==145375==ERROR: ThreadSanitizer failed to allocate 0x1f10000 (32571392) bytes at address caf0b0c70000 (errno: 12)
```
Switching back to the stable package, this works. Both stable and unstable packages work without `-race`

### Expected behaviour

The program should compile and run without error.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.05 (Warbler), 25.05.812676.c2448301fb85`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/igxxaqzi057by2pjgh4rqsv1xz5hr8np-nixos-25.05/nixos`
```
### Notify maintainers

@LunNova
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
GitHub: https://github.com/NixOS/nixpkgs/issues/461539
