From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildDotnetModule: publish is unconditional even when multitargeting
Date: Sat, 22 Nov 2025 23:00:27 +0000
Message-ID: <464128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464128
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`buildDotnetModule` currently takes `packNuget` (great!) but nevertheless unconditionally performs `dotnet publish`. That makes life harder when you're building a library that multi-targets, because `dotnet publish` requires a target framework, and if it's ambiguous (because the library has `<TargetFrameworks>`) then the publish fails. When I'm building a library, I don't think I've *ever* actually wanted a `dotnet publish` step, but [right now it seems to be unconditional](https://github.com/NixOS/nixpkgs/blob/54b0f8b93a4554c82c60f899bc4fa0d3589f2dcf/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh#L423).

### Steps to reproduce

`nix build` in https://github.com/Smaug123/nixpkgs-dotnet-issue at commit 4e2ec2213080b08d5f701d9d6cdf085c0021c660 .

flake.nix:
```nix
{
  description = "Repro of deficiency";

  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = {
    nixpkgs,
    flake-utils,
    ...
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {
        inherit system;
      };
      pname = "Foo";
      dotnet-sdk = pkgs.dotnetCorePackages.sdk_9_0;
      dotnet-runtime = pkgs.dotnetCorePackages.runtime_9_0;
      version = "0.1";
    in {
      packages = {
        default = pkgs.buildDotnetModule {
          inherit pname version dotnet-sdk dotnet-runtime;
          name = "Foo";
          src = ./.;
          projectFile = "./Foo/Foo.fsproj";
          nugetDeps = ./nix/deps.json; # `nix build .#default.fetch-deps && ./result nix/deps.json`
          doCheck = true;
          packNuget = true;
        };
      };
      devShell = pkgs.mkShell {
        buildInputs = [dotnet-sdk];
      };
    });
}
```
Foo/Foo.fsproj:
```xml
<Project Sdk="Microsoft.NET.Sdk">

    <PropertyGroup>
      <TargetFrameworks>netstandard2.0;net8.0</TargetFrameworks>
    </PropertyGroup>

    <ItemGroup>
        <Compile Include="Library.fs" />
    </ItemGroup>
</Project>
```
Foo/Library.fs:
```fsharp
namespace Foo

module Foo =
    let hello = "hi"
```
### Expected behaviour

The build succeeds and results in a NuGet package.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/7yzwp99zg2qsv3pwf3b4jariqxfid8n7-source`

### Notify maintainers

@kuznero @mdarocha @corngood

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/464128
