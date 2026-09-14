From: "vietNGit" <vietNGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brave: cannot build brave on aarch64-darwin
Date: Mon, 14 Sep 2026 09:30:46 +0000
Message-ID: <563147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563147
X-GitHub-Login: vietNGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

brave package fail to build upon updating nixpkgs rev to: 02f5696b0e6097e589076d886b317b83ff0437d7

### Steps to reproduce

On nix darwin system, points nixpkgs.url to nixpkgs-unstable branch. Add brave as a pkg to environment.systemPackages.
Run nix flake update --flake then darwin-rebuild switch --flake.
Observe that darwin-rebuild fails with error:
```
error: Cannot build '/nix/store/7w597yszl013ch319kn75lsyj8yf05ih-brave-1.94.121.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/zn6j1rimyzc468fax69li5pagbgiipql-brave-1.94.121
       Last 4 log lines:
       > structuredAttrs is enabled
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/qbg8p3gv9apzlmd0gz97gg7hpc0dfdcw-Brave-Browser-arm64.dmg
       > unpacker produced multiple directories
       For full logs, run:
         nix log /nix/store/7w597yszl013ch319kn75lsyj8yf05ih-brave-1.94.121.drv
error: Cannot build '/nix/store/r2s2qaizzzxy1i0w2akwy8pq5nrlr4gw-system-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/crm09r83n6n1nddgsf127c4bgxsjy2dg-system-applications
error: Cannot build '/nix/store/87gra7zyqf34bpx4aa3kjdgzclrbc6i8-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2a4z4gnmwwlrzk5825rdz7c9lg9k9dwr-system-path
error: Cannot build '/nix/store/c2j9x5rxqm1c41nfqvqk8560ha81n44h-darwin-system-26.11.4cff07d.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x2id73a2sxn41i57g3b9dqdx4qpfynrq-darwin-system-26.11.4cff07d
```

### Expected behaviour

`darwin-rebuild switch --flake` should finish successfully

### Screenshots

_No response_

### Relevant log output

```console
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/qbg8p3gv9apzlmd0gz97gg7hpc0dfdcw-Brave-Browser-arm64.dmg
unpacker produced multiple directories
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/q55nzxqgv4jksdpfa8b5pla6dfqwapz3-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@uskudnik @JeffLabonte @nasirhm @buckley310 @rachalaraj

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
GitHub: https://github.com/NixOS/nixpkgs/issues/563147
