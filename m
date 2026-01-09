From: "bearoffwork" <bearoffwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hammerspoon: init at 1.1.0
Date: Fri, 09 Jan 2026 17:48:56 +0000
Message-ID: <477520.c3729961674@nixpkgs.nixlore.dev>
In-Reply-To: <477520@nixpkgs.nixlore.dev>
References: <477520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477520#issuecomment-3729961674
X-GitHub-Login: bearoffwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Eveeifyeve,

I've been searching for a way to build from source.
After checking the upstream GitHub Actions workflow and testing locally,
there are some blockers I wanted to check with you about.

## What i tried
The upstream workflow uses Xcode 16.1.0 for building.

- [workflow](https://github.com/Hammerspoon/hammerspoon/blob/1.1.0/.github/workflows/ci_nightly.yml#L69)
- [build script](https://github.com/Hammerspoon/hammerspoon/blob/1.1.0/scripts/build.sh#L291)
- xcode project: [object version 54](https://github.com/Hammerspoon/hammerspoon/blob/fa0c91abcd0b53702999bd23f9c01a5474bcb564/Hammerspoon.xcodeproj/project.pbxproj#L6) which maps to [Xcode 12.0](https://github.com/CocoaPods/Xcodeproj/blob/2cf6a2263d2b164b87c1fdaed340667046b4e44d/lib/xcodeproj/constants.rb#L142) (released 2020)

### xcbuild

Segfaults when building. The build log shows `warning: object version 54 may be unsupported` before crashing.
The [package](https://github.com/facebook/xcbuild) has been unmaintained since 2019, predating this xcode project format.

Build log
```
hammerspoon> structuredAttrs is enabled
hammerspoon> Running phase: unpackPhase
hammerspoon> unpacking source archive /nix/store/9y8552r7qcyyv8s08g6dsckc5wl4pi2j-source
hammerspoon> source root is source
hammerspoon> Running phase: patchPhase
hammerspoon> Running phase: updateAutotoolsGnuConfigScriptsPhase
hammerspoon> Running phase: configurePhase
hammerspoon> no configure script, doing nothing
hammerspoon> Running phase: buildPhase
hammerspoon> running xcodebuild: -workspace Hammerspoon.xcworkspace -scheme Hammerspoon -configuration Release CODE_SIGN_IDENTITY=- CODE_SIGNING_ALLOWED=YES CODE_SIGNING_REQUIRED=NO
hammerspoon> warning: unhandled Platform key FamilyDisplayName
hammerspoon> warning: object version 54 may be unsupported
hammerspoon> warning: unhandled ShellScriptBuildPhase key alwaysOutOfDate
hammerspoon> warning: unhandled ShellScriptBuildPhase key alwaysOutOfDate
hammerspoon> warning: unhandled ShellScriptBuildPhase key alwaysOutOfDate
hammerspoon> warning: unhandled ShellScriptBuildPhase key inputFileListPaths
hammerspoon> warning: unhandled ShellScriptBuildPhase key outputFileListPaths
hammerspoon> warning: object version 54 may be unsupported
hammerspoon> warning: unhandled Project key minimizedProjectReferenceProxies
hammerspoon> warning: unhandled Project key preferredProjectObjectVersion
hammerspoon> warning: unhandled FileReference key indentWidth
hammerspoon> warning: unhandled FileReference key tabWidth
hammerspoon> warning: unhandled ShellScriptBuildPhase key inputFileListPaths
hammerspoon> warning: unhandled ShellScriptBuildPhase key outputFileListPaths
hammerspoon> Build settings from the command line:
hammerspoon>     CODE_SIGNING_ALLOWED=YES
hammerspoon>     CODE_SIGNING_REQUIRED=NO
hammerspoon>     CODE_SIGN_IDENTITY=-
hammerspoon>     OBJROOT=/nix/var/nix/builds/nix-5567-4080078063/source/Intermediates
hammerspoon>     SYMROOT=/nix/var/nix/builds/nix-5567-4080078063/source/Products
hammerspoon>
hammerspoon> /nix/store/696k6a2bv6aq17rymhbsriawqsfvg8j6-xcbuild-hook/nix-support/setup-hook: line 1:  5615 Segmentation fault: 11     xcodebuild SYMROOT=$PWD/Products OBJROOT=$PWD/Intermediates "${flagsArray[@]}" build
```
Source at: [`hammerspoon-build-from-source` branch](https://github.com/bearoffwork/nixpkgs/tree/hammerspoon-build-from-source/pkgs/by-name/ha/hammerspoon/package.nix).

### darwin.xcode_16_1

This exists in nixpkgs, but uses [`requireFile`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/darwin/xcode/default.nix#L29-L43) and [`hydraPlatforms = []`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/darwin/xcode/default.nix#L51).

### xcodeWrapper

This uses an impure path to /Applications/Xcode.app, so not buildable on Hydra.

seems like currently there's no viable way to build modern xcode projects(16.1 released 2024), or am i missing something?

## Current Pattern in nixpkgs

Similar macOS accessibility apps use upstream binaries:
- [maccy](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ma/maccy/package.nix#L12-L15) (clipboard manager requiring accessibility)
- [rectangle](https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/pkgs/by-name/re/rectangle/package.nix#L13-L16) (window manager requiring accessibility)

Given these constraints, would the upstream binary approach be acceptable?
