From: "Swofty-Developments" <Swofty-Developments@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ryubing-canary: init at 1.3.309
Date: Sat, 16 May 2026 10:53:58 +0000
Message-ID: <520808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520808
X-GitHub-Login: Swofty-Developments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

This adds `ryubing-canary` as a sibling to the existing `ryubing` package. Ryubing is the community-maintained fork of Ryujinx, the Nintendo Switch emulator. Stable Ryubing releases are tagged and slow-moving (the current `ryubing` package pins 1.3.3), but the project also publishes per-commit canary builds that contain in-progress fixes which have not yet made it into a stable tag. Several of those fixes, notably the audio renderer changes that a number of titles depend on, currently only exist on the canary track.

Adding a separate `-canary` attribute means users can opt into the bleeding edge without us having to constantly retag `ryubing` and disrupt the reproducibility expectations of people who are happy on the stable build. This mirrors the pattern Nixpkgs already uses for other projects with rolling release cadences.

### A few notes on the implementation

The canary builds target .NET 10, so this package uses `dotnetCorePackages.sdk_10_0` and `runtime_10_0` rather than the 9.0 pair the stable package pins.

Avalonia 11.3 ships in canary, and on Linux it now requires an explicit default font family or `FontManager` throws at startup with "Default font family name can't be null or empty." There is a small `postPatch` that wires `AppBuilder.Configure` to use the JetBrains Mono asset the project already bundles. A code comment in `package.nix` explains the reason.

Platforms are restricted to `x86_64-linux` for this initial submission, since that is the surface I can actually exercise. Darwin and aarch64 can be enabled in a follow-up once someone with the hardware verifies them.

## Things done

Built on platform(s):
- [x] x86_64-linux
- [ ] aarch64-linux
- [ ] x86_64-darwin
- [ ] aarch64-darwin

Other:
- [x] Built locally with sandboxing enabled
- [x] Ran the resulting `Ryujinx` binary and exercised it on a number of titles that crash or hang on the stable `ryubing` build, all of which booted and played correctly on canary
- [ ] NixOS test (none exists for this package family)
- [x] Adheres to [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

## Maintainership

Adding myself (`swofty`) as the maintainer for this package and happy to keep it current as canary releases land. Not touching the maintainership of the existing stable `ryubing` package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520808
base-commit: 49f4c9c293f53d091f1cdb85ec8fa45d62eeba01
