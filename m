From: "miguelpduarte" <miguelpduarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bugwarrior: Transient dependency on taskwarrior2 via taskw breaks interaction with tasks
Date: Tue, 02 Jun 2026 13:38:04 +0000
Message-ID: <527137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527137
X-GitHub-Login: miguelpduarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Since nix defines dependencies explicitly, even though `taskw` by design "shells out" to taskwarrior's CLI, which should provide "always up to date" interface/API, `bugwarrior` ends up depending on `taskwarrior2` transitively via `taskw`.

`taskwarrior` is the "new" (released 2024-03-24) version that uses a different database format.

As such, using the `bugwarrior` package "naively" will mean creating `.data` files and being unable to interact with the actual "main" `taskwarrior` tasks and DB. `taskwarrior` itself also logs warnings when running, notifying the user of the "leftover" (i.e. pre-migration) files:
```
Found existing '*.data' files in ~/.local/share/task
```

### Steps to reproduce

1. Run `bugwarrior pull` with some tasks being selected to be added.
2. Run `taskwarrior` and see the warning about existing `*.data` files.
3. Import tasks to `taskwarrior` with `task import-v2`
4. Update tasks using `taskwarrior`
5. Notice that `bugwarrior` is unable to detect updates to the imported tasks and will attempt to "add" them again, resulting in `2.` again.

### Expected behaviour

The new data format should be used instead, so using `bugwarrior` should not result in creating `.data` files, and it should be able to correctly "track" the imported tasks.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/ri9hwl1nnb6ylgn4dzpjr6m7lp9iqw8r-source`

### Notify maintainers

@nbp 
@ryneeverett 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527137
