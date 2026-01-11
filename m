From: "IdaCryze" <IdaCryze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xemu: Failed to initialize Vulkan renderer: SDL_CreateWindow failed: Failed loading libvulkan.so.1: libvulkan.so.1: cannot open shared object file: No such file or directory
Date: Sun, 11 Jan 2026 02:43:50 +0000
Message-ID: <478908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478908
X-GitHub-Login: IdaCryze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

On Linux, xemu v0.8.130 as of writing this (or the underlying SDL) reports not being able to find the Vulkan Loader library as it automatically falls back to the OpenGL rendering backend:
`Failed to initialize Vulkan renderer: SDL_CreateWindow failed: Failed loading libvulkan.so.1: libvulkan.so.1: cannot open shared object file: No such file or directory`
~~Might be related to xemu crashing after switching from OpenGL renderer to Vulkan and resetting the emulator.~~
Things that have been tried:
Pointing LD_PRELOAD and LD_LIBRARY_PATH to Vulkan Loader library to no avail.
Setting the SDL_VULKAN_LIBRARY environment variable to point to said loader fixes seems to solve the problem, but that is not what I would call expected behaviour.

### Steps to reproduce

Set up your xemu install, if not already done.
~~Switch from the OpenGL renderer to Vulkan during runtime or~~ add this to ${HOME}/.local/share/xemu/xemu/xemu.toml before starting the emulator if not present or set to something else:
[display]
renderer='VULKAN'

### Expected behaviour

The Vulkan renderer should just work without setting environment variables.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4, NixOS, 26.05 (Yarara), 26.05.20260108.3497aa5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos-23.05"`
 - channels(admin): `""`
 - nixpkgs: `/nix/store/aqhcr0kv7d91rfm0ca77rbakjk5gkbq6-source`

### Notify maintainers


@marcin-serwin @matteo-pacini 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478908
