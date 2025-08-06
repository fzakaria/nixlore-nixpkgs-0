From: "JulienUsson" <JulienUsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_eventstore_(now_kurrent)_23.6.0_=E2=86=92_25.0.?= =?utf-8?q?1?=
Date: Wed, 06 Aug 2025 21:27:22 +0000
Message-ID: <431589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431589
X-GitHub-Login: JulienUsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Package name

EventStore (now it's kurrent)

### Upstream version

25.0.1

### Nixpkgs version

23.6.0

### Changelog

https://github.com/kurrent-io/KurrentDB/releases/tag/v25.0.1

### Additional context

Hi,

I’m trying to upgrade the package [Kurrent](https://github.com/kurrent-io/KurrentDB) (formerly [EventStore](https://github.com/NixOS/nixpkgs/blob/18b83096918e5a6a4ca0a0801cb29c8d7edd9584/pkgs/servers/nosql/eventstore/default.nix))

However, I’m running into a build issue with the new version. During the build, I get the following error:

```
Build FAILED.

/build/nuget.QGZKec/packages/gitinfo/3.3.3/build/GitInfo.targets(433,5): warning GI002: Could not retrieve repository url for remote 'origin' [/build/source/src/EventStore.Common/EventStore.Common.csproj]
/nix/store/54gypa80kzw14zawp2x963cd9gddbvs0-dotnet-sdk-8.0.406/share/dotnet/sdk/8.0.406/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(154,5): error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'browser-wasm'. [/build/source/src/KurrentDB.UI/KurrentDB.UI.csproj]
/nix/store/54gypa80kzw14zawp2x963cd9gddbvs0-dotnet-sdk-8.0.406/share/dotnet/sdk/8.0.406/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(154,5): error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'browser-wasm'. [/build/source/src/KurrentDB.UI/KurrentDB.UI.csproj]
/nix/store/54gypa80kzw14zawp2x963cd9gddbvs0-dotnet-sdk-8.0.406/share/dotnet/sdk/8.0.406/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(154,5): error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'browser-wasm'. [/build/source/src/KurrentDB.UI/KurrentDB.UI.csproj]
/nix/store/54gypa80kzw14zawp2x963cd9gddbvs0-dotnet-sdk-8.0.406/share/dotnet/sdk/8.0.406/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(154,5): error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'browser-wasm'. [/build/source/src/KurrentDB.UI/KurrentDB.UI.csproj]
    1 Warning(s)
    4 Error(s)
```

It seems related to the KurrentDB.UI project which uses Blazor/WebAssembly. I’m not sure how to properly handle this within Nixpkgs.

Here is my default.nix:
```
{
  bintools,
  buildDotnetModule,
  dotnetCorePackages,
  fetchFromGitHub,
  git,
  glibcLocales,
  lib,
  mono,
  stdenv,
}: let
  mainProgram = "KurrentDB";
in
  buildDotnetModule rec {
    pname = "Kurrent";
    version = "25.0.1";

    src = fetchFromGitHub {
      owner = "kurrent-io";
      repo = "KurrentDB";
      rev = "v${version}";
      hash = "sha256-c1G1glNOLqDJvdDPWkPURoLilIPrDKU64c5wOMLi7OY=";
      leaveDotGit = true;
    };

    # Fixes application reporting 0.0.0.0 as its version.
    MINVERVERSIONOVERRIDE = version;

    dotnet-sdk = dotnetCorePackages.sdk_8_0-bin;
    dotnet-runtime = dotnetCorePackages.aspnetcore_8_0-bin;

    nativeBuildInputs = [
      git
      glibcLocales
      bintools
    ];

    runtimeDeps = [mono];

    executables = [mainProgram];

    nugetDeps = ./deps.json;

    projectFile = "src/KurrentDB/KurrentDB.csproj";

    meta = with lib; {
      homepage = "https://www.kurrentdb.io";
      description = "Event sourcing database";
      license = licenses.bsd3;
      maintainers = with maintainers; [
        puffnfresh
        mdarocha
      ];
      platforms = [
        "x86_64-linux"
      ];
      inherit mainProgram;
    };
  }
```

Any advice or pointers on how to approach packaging this would be greatly appreciated!

[deps.json](https://github.com/user-attachments/files/21638463/deps.json)

### Notify maintainers

@puffnfresh @mdarocha 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431589
