From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Mon, 24 Nov 2025 13:07:04 +0000
Message-ID: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Since I added dotnet 10 (SDK, runtime and aspnetcore) to my dotnet-combined package, I can run projects targeting dotnet 10. But if I try to run a project targetting dotnet 9, I get this error

```
You must install or update .NET to run this application.

App: /home/gaj/.nuget/packages/swashbuckle.aspnetcore.cli/9.0.6/tools/net9.0/any/dotnet-swagger.dll
Architecture: x64
Framework: 'Microsoft.NETCore.App', version '9.0.0' (x64)
.NET location: /nix/store/9pa71r5z5sw8z63x1ci4s08b9bj22cz5-dotnet-sdk-10.0.100/share/dotnet/

The following frameworks were found:
  10.0.0 at [/nix/store/9pa71r5z5sw8z63x1ci4s08b9bj22cz5-dotnet-sdk-10.0.100/share/dotnet/shared/Microsoft.NETCore.App]
```

My dotnet combined package is defined as

```
with pkgs.dotnetCorePackages;
    combinePackages [
      runtime_6_0-bin
      runtime_7_0-bin
      runtime_8_0-bin
      runtime_9_0-bin
      runtime_10_0-bin
      aspnetcore_6_0-bin
      aspnetcore_7_0-bin
      aspnetcore_8_0-bin
      aspnetcore_9_0-bin
      aspnetcore_10_0-bin
      #sdk_9_0-bin
      sdk_10_0-bin
      pkgs.openldap
  ]
```

Before upgrading to dotnet10, so, with dotnet 9 SDK, there was no problem running projects targetting older frameworks.

### Steps to reproduce

Use the combined net core packages described above. Create a dotnet project targeting dotnet 9. Try to run the project.

### Expected behaviour

The correct dotnet9 binary should be found and the project should run

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251122.1c69805`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/h1hadfn6kxjaan80vy4k78iwsnqhhd72-source`

### Notify maintainers

@corngood 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464575
