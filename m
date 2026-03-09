From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/radicle: cannot interact with running radicle-node service
Date: Mon, 09 Mar 2026 17:23:46 +0000
Message-ID: <498293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498293
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

With the service setup as it is (with `BindReadOnlyPaths`), interaction with the running node via `rad` fails, because the keys and config are zero-length files outside the service namespace.

eg:
 
```console
$ RAD_HOME=/var/lib/radicle rad node status
✗ Error: Could not load radicle profile: ssh keygen: length invalid
```

> I apologize in advance if this ends up being a non-bug: I've dug around and even read (some of) the radicle source code, but I've not found alternate ways to interact with a node except through `RAD_HOME`.


### Steps to reproduce

(see above)

### Expected behaviour

it should be possible to use `rad`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.75, NixOS, 25.11 (Xantusia), 25.11.20260306.71caefc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/arylzmnn080w2i8hi0x45pgkd3mmp53r-source`


### Notify maintainers

@lorenzleutgeb @ju1m 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498293
