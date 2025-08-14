From: "Lippiece" <Lippiece@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: v2rayn: fails to launch on x86_64-linux
Date: Thu, 14 Aug 2025 11:11:39 +0000
Message-ID: <433629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433629
X-GitHub-Login: Lippiece
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I run `v2rayN`, it crashes with an error about being unable to find shared libs.

### Steps to reproduce

Run `v2rayN`

### Expected behaviour

It runs

### Screenshots

_No response_

### Relevant log output
```console
Unhandled exception. System.DllNotFoundException: Unable to load shared library 'libX11.so.6' or one of its dependencies. In order to help diagnose loading problems, consider using a tool like strace. If you're using glibc, consider setting the LD_DEBUG environment variable:
/nix/store/35dizqn3m8q1rks2kv0r190p0azb5kmh-v2rayn-7.13.2/lib/v2rayn/libX11.so.6: cannot open shared object file: No such file or directory
/nix/store/4l9n7yn19k6i1hmm7h2mhw8gzr0l7irp-dotnet-runtime-8.0.18/share/dotnet/shared/Microsoft.NETCore.App/8.0.18/libX11.so.6: cannot open shared object file: No such file or directory
/nix/store/35dizqn3m8q1rks2kv0r190p0azb5kmh-v2rayn-7.13.2/lib/v2rayn/liblibX11.so.6: cannot open shared object file: No such file or directory
/nix/store/4l9n7yn19k6i1hmm7h2mhw8gzr0l7irp-dotnet-runtime-8.0.18/share/dotnet/shared/Microsoft.NETCore.App/8.0.18/liblibX11.so.6: cannot open shared object file: No such file or directory
/nix/store/35dizqn3m8q1rks2kv0r190p0azb5kmh-v2rayn-7.13.2/lib/v2rayn/libX11.so.6.so: cannot open shared object file: No such file or directory
/nix/store/4l9n7yn19k6i1hmm7h2mhw8gzr0l7irp-dotnet-runtime-8.0.18/share/dotnet/shared/Microsoft.NETCore.App/8.0.18/libX11.so.6.so: cannot open shared object file: No such file or directory
/nix/store/35dizqn3m8q1rks2kv0r190p0azb5kmh-v2rayn-7.13.2/lib/v2rayn/liblibX11.so.6.so: cannot open shared object file: No such file or directory
/nix/store/4l9n7yn19k6i1hmm7h2mhw8gzr0l7irp-dotnet-runtime-8.0.18/share/dotnet/shared/Microsoft.NETCore.App/8.0.18/liblibX11.so.6.so: cannot open shared object file: No such file or directory

   at Avalonia.X11.XLib.XInitThreads()
   at Avalonia.X11.AvaloniaX11Platform.Initialize(X11PlatformOptions options)
   at Avalonia.AvaloniaX11PlatformExtensions.<>c.<UseX11>b__0_0()
   at Avalonia.AppBuilder.SetupUnsafe()
   at Avalonia.AppBuilder.Setup()
   at Avalonia.AppBuilder.SetupWithLifetime(IApplicationLifetime lifetime)
   at Avalonia.ClassicDesktopStyleApplicationLifetimeExtensions.StartWithClassicDesktopLifetime(AppBuilder builder, String[] args, Action`1 lifetimeBuilder)
   at v2rayN.Desktop.Program.Main(String[] args) in /build/source/v2rayN/v2rayN.Desktop/Program.cs:line 23
fish: Job 1, 'v2rayN' terminated by signal SIGABRT (Abort)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250809.85dbfc7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lippiece/.config/nix/nix.conf:/nix/store/y7gcqfnxqybpdypmgbvxx2j1dp6p3gzh-plasma-workspace-6.4.4/etc/xdg/nix/nix.conf:/nix/store/bl7whs4zl7pb6hlsyzqidr9w389b8888-kglobalacceld-6.4.4/etc/xdg/nix/nix.conf:/nix/store/riqq0zqiy8v3q1k6yq9w9325dq7rihyb-baloo-6.16.0/etc/xdg/nix/nix.conf:/home/lippiece/.config/kdedefaults/nix/nix.conf:/nix/store/y7gcqfnxqybpdypmgbvxx2j1dp6p3gzh-plasma-workspace-6.4.4/etc/xdg/nix/nix.conf:/nix/store/bl7whs4zl7pb6hlsyzqidr9w389b8888-kglobalacceld-6.4.4/etc/xdg/nix/nix.conf:/nix/store/riqq0zqiy8v3q1k6yq9w9325dq7rihyb-baloo-6.16.0/etc/xdg/nix/nix.conf:/home/lippiece/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lippiece/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lippiece/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lippiece/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/80jr8vinb0c3az4x2ka2fwn9hbzwa6n0-lix-2.93.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/lippiece/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/433629
