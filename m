From: "liamdiprose" <liamdiprose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnuradio: devShell with pythonEnv overrides gnuradio-companion wrapper
Date: Sun, 10 May 2026 23:51:11 +0000
Message-ID: <518886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518886
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Hello maintainers,

A minor usability bug when combining GNU Radio and it's pythonEnv in a single devShell. I'm not sure if we even want to fix it, but I wanted to leave a record in case it trips someone else up.

I've created a devShell that provides `gnuradio-companion` and a `python` capable of running compiled flowgraphs.


```nix
devShells.x86_64-linux.default = with pkgs; mkShell {
  packages = [
    gnuradio
    gnuradio.pythonEnv
  ];
}
```

However, if `gnuradio` is listed after `gnuradio.pythonEnv`, the shell provides the unwrapped version of `gnuradio-companion`, causing gobject-instrospection to fail. This can be fixed by listing `gnuradio` **before** `gnuradio.pythonEnv` (as above). 

This line 

https://github.com/NixOS/nixpkgs/blob/30e63b456b674a08c3a5fc32e0276a68bd95191d/pkgs/applications/radio/gnuradio/wrapper.nix#L86

might be able to be changed to 
```nix
self.python.withPackages (ps: pythonPakgs);
```

but I understand it could cause infinite recursion. I'll let you decide if it's worth the risk.

Anyway, now I understand what's happening, I'm very happy to be using GNURadio with Nix; it's a real superpower. 

Thank you

### Steps to reproduce

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/release-25.11";
  outputs = { nixpkgs }:
    devShells.x86_64-linux.default = with nixpkgs.legacyPackages.x86_64-linux; mkShell {
      packages = [
        gnuradio.pythonEnv
        gnuradio
      ];
    };
}
```


```bash
$ nix develop
$ gnuradio-companion
```

### Expected behaviour

The devShell should find the wrapped version gnuradio-companion, or users should be aware that `gnuradio` should be listed before `gnuradio.pythonEnv`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0, NixOS, 25.11 (Xantusia), 25.11.20260418.476ab76`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/d59g21ha2jmc1rhssmw8b9xi1saisqp5-source`

### Notify maintainers

@doronbehar 
@bjornfor 
@fpletz 
@jiegec 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/518886
