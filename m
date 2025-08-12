From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xivlauncher: fails to launch since #420536
Date: Tue, 12 Aug 2025 22:12:53 +0000
Message-ID: <433218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433218
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Since #420536 (specifically, I bisected this to 8713126d0f7d07fc56cc0ac4d901ae0a597a62b2), xivlauncher crashes on startup:

```
$ ./result/bin/XIVLauncher.Core
Unhandled exception. System.TypeInitializationException: The type initializer for 'Veldrid.Sdl2.Sdl2Native' threw an exception.
 ---> System.IO.FileNotFoundException: Could not find or load the native library from any name: [ libSDL2-2.0.so, libSDL2-2.0.so.0, libSDL2-2.0.so.1 ]
   at NativeLibraryLoader.LibraryLoader.LoadNativeLibrary(String[] names, PathResolver pathResolver)
   at NativeLibraryLoader.NativeLibrary..ctor(String[] names, LibraryLoader loader, PathResolver pathResolver)
   at NativeLibraryLoader.NativeLibrary..ctor(String[] names)    at Veldrid.Sdl2.Sdl2Native.LoadSdl2()
   at Veldrid.Sdl2.Sdl2Native..cctor()
   --- End of inner exception stack trace ---
   at Veldrid.Sdl2.Sdl2Native.SDL_Init(SDLInitFlags flags)
   at XIVLauncher.Core.Program.Main(String[] args) in C:/goatsoft/xl/XIVLauncher.Core/Program.cs:line 264
```

### Steps to reproduce

`nix run nixpkgs#xivlauncher`

### Expected behaviour

it should work? this issue template is tiresome sometimes...

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I am one of the package maintainers, filing this to make sure I don't forget about the problem and also so I can ping @corngood as the author of the relevant commit: do you have any idea what might have broken? I don't...

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11.20250809.85dbfc7`
 - multi-user?: `yes`                                          - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3-pre20250723-1a4393d
System type: x86_64-linux                                     Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux                                      Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf                  User configuration files: /home/ash/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ash/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ash/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ash/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store                                   State directory: /nix/var/nix
Data directory: /nix/store/nac3vg3k6a2zc88szfdba0bxz8rmkq2x-lix-2.93.3-pre20250723-1a4393d/share`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`

### Notify maintainers

despite everything, it's still me (and also @witchof0x20)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/433218
