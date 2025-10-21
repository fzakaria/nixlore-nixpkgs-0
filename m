From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eget: `eget` installs a broken `test` binary
Date: Tue, 21 Oct 2025 04:36:56 +0000
Message-ID: <454089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454089
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After installing `eget` via `home-manager`, I started getting weird errors when some tests I was running were trying to use the standard `test` utility.

```console
$ test -f c
exec: no command
```

Turns out `test` on my system is `/nix/store/0yicr4505ygp86gwc44b1xkargqz8hv8-eget-1.3.4/bin/test`.

```console
$ realpath $(which test)
/nix/store/0yicr4505ygp86gwc44b1xkargqz8hv8-eget-1.3.4/bin/test
```

### Steps to reproduce

See above

### Expected behaviour

Eget should not install a `test` binary

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I believe this was *not* a problem a few weeks ago, so it might really be a problem with `testers` (whatever that is)

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.8.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/3qb1vcqah87n5hi5pd57m7jmjn78lpkb-source`



### Notify maintainers

@zendo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454089
