From: "Tomate0613" <Tomate0613@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: godot-mono: Ships incorrect dotnet-sdk version
Date: Fri, 21 Nov 2025 18:49:49 +0000
Message-ID: <463831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463831
X-GitHub-Login: Tomate0613
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

For exporting the project for android, godot expects dotnet-sdk 9 instead of dotnet-sdk 8

The .csproj looks like this
```csproj
<Project Sdk="Godot.NET.Sdk/4.5.1">
  <PropertyGroup>
    <TargetFramework>net8.0</TargetFramework>
    <TargetFramework Condition=" '$(GodotTargetPlatform)' == 'android' ">net9.0</TargetFramework>
    <EnableDynamicLoading>true</EnableDynamicLoading>
  </PropertyGroup>
</Project>
```
### Steps to reproduce

- Create project which includes a c# script
- Try to export for android

### Expected behaviour

dotnet-sdk 9 should be used instead

### Screenshots

https://github.com/user-attachments/assets/ab939248-481e-4d96-a3b3-58e1da9e338b

https://github.com/user-attachments/assets/6ae0d97d-2c33-4c1a-848e-aa5d190ff81c

### Relevant log output
```console

```
### Additional context

I did some limited testing and this seems to work
https://github.com/Tomate0613/nixpkgs/commit/5f2a7d10d94cd0124b390eccd7004698cc47f5de

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.11 (Xantusia), 25.11.20251117.89c2b23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/f640ps0hcp7w5jzg18djf8gdhl6r2rnl-source`

### Notify maintainers

@shiryel @corngood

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
GitHub: https://github.com/NixOS/nixpkgs/issues/463831
