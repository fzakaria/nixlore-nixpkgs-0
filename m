From: "pmilic021" <pmilic021@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet-sdk: crashes at startup on macOS 26.4.1 (SIGABRT in ICU locale code)
Date: Tue, 21 Apr 2026 12:04:26 +0000
Message-ID: <512070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512070
X-GitHub-Login: pmilic021
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

After updating to macOS 26.4.1 (build 25E253) on Apple Silicon, `dotnet` from `pkgs.dotnetCorePackages.sdk_8_0` crashes immediately on any invocation (`dotnet`, `dotnet --info`, `dotnet --help`) with SIGABRT. The crash originates from ICU locale code called via `GlobalizationNative_GetLocaleInfoString` in `libcoreclr.dylib`.

### Steps to reproduce

1. Be on macOS 26.4.1 (25E253), aarch64.
2. Enter a shell with the SDK:
   `nix-shell -p dotnetCorePackages.sdk_8_0`
3. Run `dotnet --info`
   - Crashes with SIGABRT (exit 134).
4. Run `DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1 dotnet --info`
   - Works.

### Expected behaviour

`dotnet --info` prints SDK information without crashing.

### Screenshots

_No response_

### Relevant log output

```console
Termination Reason: SIGNAL 6 Abort trap: 6
Application Specific Information: abort() called

Thread 0 Crashed:
  __pthread_kill
  pthread_kill
  abort
  icu::Locale::Payload::move(icu::Locale::Payload&&)
  icu::Locale::Locale(icu::Locale&&)
  icu::number::UnlocalizedNumberFormatter::UnlocalizedNumberFormatter(...)
  icu::DecimalFormat::DecimalFormat(...)
  unum_open
  GetLocaleInfoDecimalFormatSymbol
  GlobalizationNative_GetLocaleInfoString  [libcoreclr.dylib]
```

### Additional context

Root cause appears consistent with known pattern of `libicucore` ABI breakage across macOS updates. Upstream report with a near-identical crash stack on iOS 17.4 simulator: dotnet/runtime#98941.

Related nixpkgs tickets (not sure how much they are relevant tho, but they do seem related):
- #301775
- #360922

Workarounds:
1. `DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1` - confirmed working. Side effect: loses culture-aware number/date formatting and culture-sensitive string operations. For projects like mine, not a issue

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"` (25.11pre889916.ffcdcf99d65c)
 - nixpkgs: `/nix/store/dpyfd9m5acas0vl3sl2bbvq626lik1n3-nixpkgs/nixpkgs`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@corngood 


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
GitHub: https://github.com/NixOS/nixpkgs/issues/512070
