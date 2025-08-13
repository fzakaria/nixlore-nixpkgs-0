From: "Phantomwise" <Phantomwise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libation: fails to launch, no error messages
Date: Wed, 13 Aug 2025 03:44:53 +0000
Message-ID: <433269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433269
X-GitHub-Login: Phantomwise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using libation from the unstable branch, it doesn't launch. Running it from the terminal doesn't help either, there are no error messages, nothing happens and I just get back my prompt.

`ps aux | grep libation` doesn't show any libation process running.

Tested:
- libation from the Stable branch --> Works, launches libation v12.3.1
- libation from the Unstable branch before the 25/07/2025 --> Used to work and launch the outdated libation v12.3.1
- libation from the Unstable branch since at least last week --> Doesn't work

It started to happen some time after the update request https://github.com/NixOS/nixpkgs/issues/428391 so it may be related to the update https://github.com/NixOS/nixpkgs/pull/428423 ?

### Steps to reproduce

Imported by `configuration.nix` :
```
{ config, pkgs, ... }:

let
	unstable = import <nixos-unstable> {
		config = config.nixpkgs.config;
		system = pkgs.system;
	};
in {
	environment.systemPackages = with unstable; [
		# unstable packages
		libation
	];
}
```
Then run libation from an app launcher or the terminal

### Expected behaviour

The app either launches or gives an error message explaining the problem

### Screenshots

https://github.com/user-attachments/assets/f4f8b3a6-74dc-4197-b623-37e8810c95fd

### Relevant log output
```console

$ libation
$ echo $?
0
```
### Additional context

_No response_

### System metadata
```
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/p2mnji2cdxgf6h27hlqzqf7g8f9bqfsi-stdenv-linux
copying path '/nix/store/p2mnji2cdxgf6h27hlqzqf7g8f9bqfsi-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.05 (Warbler), 25.05.807900.fc756aa6f5d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/4skzpi0aqn1cr5i8vn0yq5aph169cdq6-nixos-25.05/nixos`
```
### Notify maintainers

@TomaSajt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/433269
