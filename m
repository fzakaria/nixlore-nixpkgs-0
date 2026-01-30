From: "ValdemarGr" <ValdemarGr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: metals: doesn't use coursier wrapper for -J parsing
Date: Fri, 30 Jan 2026 10:18:16 +0000
Message-ID: <485281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485281
X-GitHub-Login: ValdemarGr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The current method of packaging metals fetches the classpath for the project and invokes `java` on the dependencies directly. However, metals-2 requires some flags to be passed to the JVM, the expected convention is to use -J for forwarded flags. Metals-enabled editors start the LSP server and [pass -J flags](https://github.com/scalameta/nvim-metals/commit/77bd7dc4149fa1e6ea53d044d52c20885e51c659) to the launch target.

### Steps to reproduce

Launch the LSP server with -J flags, they aren't -J stripped.
https://github.com/scalameta/metals/issues/8144

### Expected behaviour

The -J flags to be parsed.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20250913.c23193b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/lvwgkdy9nrki8qcrdsqnpfrk7562m1dc-source`


### Notify maintainers

@fabianhjr 
@jpaju 
@Tomahna 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/485281
