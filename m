From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: crispy-doom: missing several features
Date: Fri, 01 Aug 2025 20:08:11 +0000
Message-ID: <430207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430207
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

crispy-doom is compiled without a bunch of libraries, resulting in missing features. These are:
- libsamplerate: audio resampling
- libpng: PNG screenshots
- zlib: support for maps with compressed ZDBSP nodes

Please add these to the build.

It also is missing an option for the truecolor renderer. It [shouldn't be enabled by default](https://github.com/fabiangreffrath/crispy-doom/wiki/FAQ), but it should be available as an overridable option for users for whom those caveats do not apply. It needs to be this way since it is toggled at compile time.

### Steps to reproduce

- libsamplerate: since Crispy Doom enables it by default, you can just start it and see the console message `I_SDL_InitSound: use_libsamplerate=1, but libsamplerate support not compiled in.`
- libpng: start the game (into the actual game, not the menu) with `-devparm` and press F1. The screenshot will be in PCX format, which it will not be if libpng is compiled in.
- zlib: quite honestly, this one is nontrivial, but if zlib is linked to the executable it should be fine.

### Expected behaviour

Crispy Doom should be compiled with these libraries and the reproducers above should not be reproducible. There should also be an attribute (not sure if this is the right terminology) to enable the truecolor renderer.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8, NixOS, 25.11 (Xantusia), 25.11pre836203.dc9637876d0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/lrh1zkf42ppxg7pfpd7pl924g1yf6an7-nixos/nixos`

### Notify maintainers

@neonfuz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/430207
