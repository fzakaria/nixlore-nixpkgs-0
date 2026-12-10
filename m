From: "MishowHD" <MishowHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovide: failed_restart_clears_exitreason_on_surviving_server hangs with Neovim 0.13.
Date: Thu, 10 Dec 2026 11:11:57 +0000
Message-ID: <600285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600285
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210111157.xH5bjOz0zCfVGXKnG8OAItGuCgPVCrR_wQNM5hKHdBI@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

With Neovim 0.13.0 the Rust test bridge::session::tests::failed_restart_clears_exitreason_on_surviving_server hangs indefinitely. The test runs :restart on a buffer marked as modified and expects an E37 response. In Neovim 0.13 :restart now saves/restores the session, restarts the server and re-attaches UIs (:help :restart), so the expected response never arrives and the test never completes.

https://github.com/NixOS/nixpkgs/pull/599971

### Steps to reproduce

1. Have Neovim 0.13.0 on PATH and run the test suite of neovide 0.17.7.
2. Run cargo test failed_restart_clears_exitreason_on_surviving_server.
3. The test hangs (observed for over 60 s and then a 6 h CI timeout). With Neovim 0.12.7 the same test passes.

### Minimal reproducer

```nix

```

### Expected behaviour

The test completes

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8, NixOS, 27.05 (Axolotl), 27.05.20261206.f13cc22`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/5nkhmqz763hkvibmrjbwfapcvva1zmcx-source`

But i ran this on nixpkgs-review-gha CI 

### Notify maintainers


@NixOS/neovim 
@ck3d
 @caverav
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
GitHub: https://github.com/NixOS/nixpkgs/issues/600285
