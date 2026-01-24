From: "denyago" <denyago@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mactop: 2.0.5 fails to build
Date: Sat, 24 Jan 2026 21:19:12 +0000
Message-ID: <483467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483467
X-GitHub-Login: denyago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

mactop 2.0.5 fails to build on macOS due to `mkdir /homeless-shelter: read-only file system` while running `headless_test.go:40` test.

### Steps to reproduce

1. Run `nix shell "nixpkgs#mactop"`

### Expected behaviour

Succeed build and get the shell with the tool.

### Screenshots

_No response_

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/sh745076rbraasx7r3w3ij4ijidgkh4h-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage .
go: downloading golang.org/x/term v0.38.0
go: downloading github.com/prometheus/client_golang v1.23.2
go: downloading github.com/toon-format/toon-go v0.0.0-20251202084852-7ca0e27c4e8c
go: downloading github.com/metaspartan/gotui/v5 v5.0.2
go: downloading gopkg.in/yaml.v3 v3.0.1
go: downloading golang.org/x/sys v0.39.0
go: downloading github.com/prometheus/common v0.66.1
go: downloading github.com/cespare/xxhash/v2 v2.3.0
go: downloading github.com/beorn7/perks v1.0.1
go: downloading google.golang.org/protobuf v1.36.8
go: downloading github.com/prometheus/client_model v0.6.2
go: downloading github.com/mitchellh/go-wordwrap v1.0.1
go: downloading github.com/mattn/go-runewidth v0.0.19
go: downloading golang.org/x/image v0.34.0
go: downloading github.com/gdamore/tcell/v3 v3.0.5
go: downloading go.yaml.in/yaml/v2 v2.4.2
go: downloading github.com/munnerz/goautoneg v0.0.0-20191010083416-a7dc8b61c822
go: downloading github.com/clipperhouse/uax29/v2 v2.2.0
go: downloading github.com/gdamore/encoding v1.0.1
go: downloading github.com/rivo/uniseg v0.4.7
go: downloading golang.org/x/text v0.32.0
go: downloading github.com/lucasb-eyer/go-colorful v1.3.0
Building subPackage ./internal/app
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
--- FAIL: TestHeadlessIntegration (6.93s)
    headless_test.go:40: headless command failed: exit status 1
        stderr: failed to setup log file: failed to make the log directory: mkdir /homeless-shelter: read-only file system
FAIL
FAIL    github.com/metaspartan/mactop/v2/internal/app   7.541s
FAIL
```

### Additional context

_No response_

### System metadata

```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/zqx6q5j4b87ih1s03pcyj60h84liinn3-source`
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

Dear @natsukium, could you take a look, please? 🙏 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483467
