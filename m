From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sage: sage-tests take too long to run (24+ hrs) on aarch64-darwin
Date: Sat, 25 Jul 2026 15:56:05 +0000
Message-ID: <545650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545650
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When building `nix build .#sage` on an Apple Macbook Air M2, the tests take a prohibitively long time. I have not been able to see them complete in more than 24 hours of 100% CPU use. I believe hydra builds also time out on these tests, presumably using a more powerful CPU version. 

I have not dug too much deeper yet but perhaps it could be beneficial to look into it some more; if linux completes the tests on time it's likely something specific to the math libraries on darwin. Even if the root cause cannot be eliminated perhaps doing some darwin-scoped exemptions to some of the most long running tests can get the system back to green on hydra which can be helpful in flagging regressions.

### Steps to reproduce

`nix build .sage` on aarch64-darwin

### Expected behaviour

Testing completes in reasonable time-frame (4 hours? 2 hours?).

### Screenshots

_No response_

### Relevant log output

```console
Sampled the long-running process, logs here:

https://gist.github.com/t0yv0/5ae1e536b4b145bb0ddafcd381791a7d
```

### Additional context

_No response_

### System metadata

```  
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/v68j0dy4xi3k9bv9fxn09pc5l03b1jhl-source`
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@collares appreciate your thoughts on the right course of action here.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545650
