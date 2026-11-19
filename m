From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swift: SwiftUI `@State` fails on Darwin since 6.4 (SwiftUIMacros plugin not found)
Date: Thu, 19 Nov 2026 11:02:17 +0000
Message-ID: <590363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590363
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Since Swift 6.4 (#574002), `swift` propagates apple-sdk_27 instead of apple-sdk_26. In the 27.0 SDK, SwiftUICore declares `State` as an external macro as well as the property wrapper:

```swift
@attached(accessor, names: named(init), named(get), named(set)) @attached(peer, names: prefixed(`_`), prefixed(__), prefixed(`$`)) public macro State() = #externalMacro(module: "SwiftUIMacros", type: "StateMacro")
```

The `SwiftUIMacros` plugin comes with Xcode, not with the open-source toolchain, so SwiftUI code that uses `@State` no longer compiles. The 26.5 SDK only has the property wrapper, so it worked before. Asking for apple-sdk_26 in the package doesn't help, since the build still picks up the propagated 27.0 SDK.

### Steps to reproduce

1. On aarch64-darwin, build a SwiftUI package that uses `@State` with `swift`/`swiftpm`, e.g. `block-catch` from #580909.
2. It fails on current master and on every unstable eval since the Swift 6.4 staging-next merge.

I narrowed it down with Hydra-built `nixpkgs/unstable` evals (block-catch callPackage'd from #580909 at each one):

- `57e9810e4733a7ba99f8885acf98818e81c8b4ea` (Swift 6.3.3): builds, 73/73 tests pass
- `5e7788fd2ced82eb31da7f5329b55e49dc1587c8` (Swift 6.4.0): fails
- `54020e34612d3905b97ec1ed45953e21d0b4411a`, `8c9852de0834ee201b5723da4c5fe0bd5bc0afe9` and current master: fail the same way

### Expected behaviour

SwiftUI code using `@State` builds with nixpkgs' Swift on Darwin, like it did with 6.3.3 and the 26.5 SDK.

### Relevant log output

```console
block-catch> Sources/Catch/Views/MainView.swift:15:24: error: external macro implementation type 'SwiftUIMacros.StateMacro' could not be found for macro 'State()'; plugin for module 'SwiftUIMacros' not found
block-catch> 145: note: 'State()' declared here
block-catch> 1 | @attached(accessor, names: named(init), named(get), named(set)) @attached(peer, names: prefixed(`_`), prefixed(__), prefixed(`$`)) public macro State() = #externalMacro(module: "SwiftUIMacros", type: "StateMacro")
```

### Additional context

The builds ran on GitHub's macOS arm64 runners with `sandbox = relaxed`. Claude Code (claude-fable-5-2 and claude-opus-5-5) helped me bisect this and draft the report; I reviewed it.

### System metadata

Not from a local Mac: the builds ran on GitHub Actions `macos` arm64 runners with Nix, against the nixpkgs revisions above.

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@reckenrode @samasaur @stephank

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590363
