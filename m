From: "sirkha" <sirkha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kea: kea-shell has non-existant import
Date: Fri, 30 Jan 2026 17:48:49 +0000
Message-ID: <485415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485415
X-GitHub-Login: sirkha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Running kea-shell for kea 3.0.2 results in the following output:
```
Traceback (most recent call last):
  File "/nix/store/h49xwd0n5i3lm8ik7bsakj3c5nki7nd8-kea-3.0.2/./bin/kea-shell", line 27, in <module>
    import kea_connector3 as kea_connector
ModuleNotFoundError: No module named 'kea_connector3'
```
It looks like kea recently switched to meson, and the kea-shell.in file in the source includes a sys.path.append on [line 25](https://gitlab.isc.org/isc-projects/kea/-/blob/Kea-3.0.2/src/bin/shell/kea-shell.in?ref_type=tags). The result in the nix output (below) attempts to append a path that does not exist.
```
sys.path.append('/nix/store/h49xwd0n5i3lm8ik7bsakj3c5nki7nd8-kea-3.0.2/lib/python3.13/site-packages/kea')
```
### Steps to reproduce

- Build a system with kea 3.0.2
- Run kea-shell

### Expected behaviour

kea-shell does not output an import error

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.11 (Xantusia), 25.11.4882.fa83fd837f30`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/92whgkr8m3fgxwkymhxkwf134kvk53ca-nixos-25.11/nixos`

### Notify maintainers

 - @fpletz
 - @mweinelt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/485415
