From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spotify: hash mismatch in fixed-output derivation
Date: Tue, 23 Dec 2025 22:55:28 +0000
Message-ID: <473699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473699
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

observe the following error for `spotify` during build process:
```
error: hash mismatch in fixed-output derivation '/nix/store/0z8g2mw7csp7kaqwsfcvz09zky7k0rzj-SpotifyARM64.dmg.drv':
         specified: sha256-gEZxRBT7Jo2m6pirf+CreJiMeE2mhIkpe9Mv5t0RI58=
            got:    sha256-0gwoptqLBJBM0qJQ+dGAZdCD6WXzDJEs0BfOxz7f2nQ=
error: Cannot build '/nix/store/17b8hxvxny81n8y5jqbw5n4n8750gs27-spotify-1.2.75.510.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9irzaljfy1s3hkawaczg5q7hgjs7vb0k-spotify-1.2.75.510
```
### Steps to reproduce

`NIXPKGS_ALLOW_UNFREE=1 nix run github:NixOS/nixpkgs/5c32683e43a70cd1a2138101eacb1b545495df5d#spotify --impure`

### Expected behaviour

should not observe hash mismatch error

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

https://github.com/NixOS/nixpkgs/blob/a6531044f6d0bef691ea18d4d4ce44d0daa6e816/pkgs/by-name/sp/spotify/darwin.nix#L23
```
# curl -o /dev/null -v 'https://web.archive.org/web/20251029235406/https://download.scdn.co/SpotifyARM64.dmg'
...
> GET /web/20251029235406/https://download.scdn.co/SpotifyARM64.dmg HTTP/2
...
< x-archive-redirect-reason: found capture at 20251022020859
< location: https://web.archive.org/web/20251022020859/http://download.scdn.co/SpotifyARM64.dmg
...
```
Similar to https://github.com/NixOS/nixpkgs/issues/463091 where archive.org capture changed. It's not clear to me why this happens, but clearly _something_ in the file changes between the captures and thus causing the hash mismatch error during nix rebuild process.

### System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/hhyjq4dr4w4dwssm8vzq4cfjzxixhanp-source`
```
### Notify maintainers

@ftrvxmtrx @timokau @Ma27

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473699
