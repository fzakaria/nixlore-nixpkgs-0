From: "spotdemo4" <spotdemo4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swiftPackages.sourcekit-lsp: can't expand macros
Date: Mon, 07 Dec 2026 21:03:45 +0000
Message-ID: <598930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598930
X-GitHub-Login: spotdemo4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Every macro fails to expand in sourcekit-lsp (swift-testing's @Test/#expect here; any macro from lib/swift/host/plugins). `swift build` / `swift test` with the same toolchain expand them fine.

### Steps to reproduce

`Model.swift`:
```swift
import Observation

@Observable final class Model {
    var count = 0
}
```

`request.yml`:
```yaml
{
  key.request: source.request.diagnostics,
  key.sourcefile: "$PWD/Model.swift",
  key.compilerargs: ["$PWD/Model.swift"]
}
```

Running:
```sh
nix shell github:NixOS/nixpkgs/478c8314389ef60a6286b825d8ab363ab62f73bd#swift --command \
  sourcekit-lsp debug run-sourcekitd-request --request-file request.yml
```

Returns:
```
key.description: "external macro implementation type 'ObservationMacros.ObservableMacro' could not be found for macro 'Observable()'; failed to load in-process plugin server: /nix/store/spmk49gb0y6rh37c4lcngmlb8kgrqfqy-swiftc-6.4.2/lib/swift/host/libSwiftInProcPluginServer.so; /nix/store/spmk49gb0y6rh37c4lcngmlb8kgrqfqy-swiftc-6.4.2/lib/swift/host/libSwiftIfConfig.so: undefined symbol: $s19CompilerSwiftSyntax014IfConfigClauseC0V8ElementsOAA0C8ProtocolAAMc"
```

### Expected behaviour

The compiler itself handles the same file without errors:
```sh
nix shell github:NixOS/nixpkgs/478c8314389ef60a6286b825d8ab363ab62f73bd#swift --command swiftc -typecheck Model.swift
```

(exits 0)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.7, NixOS, 27.05 (Axolotl), 27.05.20261201.c555305`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.24.5) 2.35.6`
 - nixpkgs: `/nix/store/59pnz1gpkii5dk7yqicznp9b4rxcnp63-source`

### Notify maintainers

@reckenrode @Samasaur1 @stephank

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
GitHub: https://github.com/NixOS/nixpkgs/issues/598930
