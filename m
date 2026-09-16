From: "spotdemo4" <spotdemo4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: erlang: add coreutils to launcher runtimePath
Date: Wed, 16 Sep 2026 01:52:56 +0000
Message-ID: <563746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563746
X-GitHub-Login: spotdemo4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The Erlang launcher packaged by Nixpkgs invokes `dirname` and `basename`, but its wrapper does not include GNU coreutils in its runtime `PATH`.

This causes the launcher to emit `command not found` errors when it is run with only its declared runtime closure, for example from an AppImage containing a Nix store closure:

```console
/nix/store/s77vc7d5p8lpsskk2fn4pd4i021kjw9g-erlang-28.5.0.5/lib/erlang/bin/.erl-wrapped: line 24: dirname: command not found
/nix/store/s77vc7d5p8lpsskk2fn4pd4i021kjw9g-erlang-28.5.0.5/lib/erlang/bin/.erl-wrapped: line 54: basename: command not found
```

The VM may still start because the launcher has a configured `ROOTDIR`, but the diagnostics reveal that the package has an undeclared runtime command dependency.

### Steps to reproduce

Build Erlang and run it with an otherwise empty environment and unusable inherited `PATH`:

```console
$ erlang=$(nix build nixpkgs#beamPackages.erlang --no-link --print-out-paths)
$ env -i PATH=/nonexistent "$erlang/bin/erl" -noshell -eval 'halt().'
/nix/store/...-erlang-.../lib/erlang/bin/.erl-wrapped: line 24: dirname: command not found
/nix/store/...-erlang-.../lib/erlang/bin/.erl-wrapped: line 54: basename: command not found
```

The public `erl` executable is wrapped by Nixpkgs, so its declared runtime path is still applied even though the inherited `PATH` is empty.

### Expected behaviour

`${erlang}/bin/erl` should run using its declared runtime closure without depending on commands from the host environment.

### Additional context

The bug was discovered and the above was written by `gpt-5.6-sol`, but looks correct to me

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.4, NixOS, 26.11 (Zokor), 26.11.20260910.8ce4ef6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.22.3) 2.35.2`
 - nixpkgs: `/nix/store/wr3njgpzrbmxfcdys91h0x23i9v12551-source`

### Notify maintainers

@happysalada @DianaOlympos @adamcstephens @ankhers @gleber @yurrriq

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
GitHub: https://github.com/NixOS/nixpkgs/issues/563746
