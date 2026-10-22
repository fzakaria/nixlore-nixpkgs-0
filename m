From: "8Vinso8" <8Vinso8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnetCorePackages.fetchNupkg: Avalonia.X11 nuget package missing libxcursor in dotnetRuntimeDeps
Date: Thu, 22 Oct 2026 15:03:39 +0000
Message-ID: <577413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577413
X-GitHub-Login: 8Vinso8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Applications using Avalonia via the NuGet package `Avalonia.X11` fail to load cursor themes under X11/XWayland and fall back to the default legacy X11 core font cursor.

### Steps to reproduce

Open application that is using NuGet package `Avalonia.X11`
Hover cursor over the application
Cursor theme changes to default x11 core font

### Expected behaviour

Cursor follows system theme when hovering over apps that use Avalonia via NuGet

### Additional context

libxcursor is missing from dotnetRuntimeDeps
https://github.com/NixOS/nixpkgs/blob/d48bdeb1d4e3a5e192fd4a41b3cfd2f0405ba79c/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix#L52-L64
apps need to manually specify runtimeDeps = [ libxcursor ] for cursor theme to work, like here:
https://github.com/NixOS/nixpkgs/blob/e789515051c08dd0dccf00476f31a971bd8ca126/pkgs/by-name/ry/ryubing/package.nix#L69-L77

Example of affected apps:
OpenUtau
https://github.com/Optiscaler-Client/Optiscaler-Client

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.11-zen1, NixOS, 26.11 (Zokor), 26.11.20261020.02c087f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/87lfqfz7mc5dm4w75qikxhd6lkr9jisr-source`

### Notify maintainers

@NixOS/dotnet @mdarocha @corngood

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
GitHub: https://github.com/NixOS/nixpkgs/issues/577413
