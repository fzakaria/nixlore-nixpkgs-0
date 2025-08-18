From: "spencerjanssen" <spencerjanssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/github-runner: nodeRuntimes option has no effect
Date: Mon, 18 Aug 2025 21:08:58 +0000
Message-ID: <434830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434830
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

While working on #434377 I found that the `services.github-runners.*.nodeRuntimes` option has no effect. Invalid values don't cause an evaluation failure. Even valid values are never passed to the `github-runner` derivation.

### Steps to reproduce

Build a configuration with an invalid runtime:

```nix
services.github-runners.test = {
  enable = true;
  url = "https://github.com/yaxitech";
  tokenFile = builtins.toFile "github-runner.token" "not-so-secret";
  nodeRuntimes = ["invalid"];
};
```

### Expected behaviour

An evaluation failure because "invalid" is not one of the allowed values

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

It seems like the `nodeRuntimes` option hasn't worked since at least e6854b295bfa9c6d8fc43fede650d87154a3fcc8.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, Ubuntu, 24.04.2 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/2fyl9bwhakvmp7gykgv3dhnpvwp9j8mn-source

### Notify maintainers

@veehaitch 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434830
