From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sdl2-compat: pkg-config failures when including core and extra libraries
Date: Mon, 14 Jul 2025 14:06:50 +0000
Message-ID: <425109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425109
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

`pkg-config` fails to find some of the SDL2 libraries. (In the rust sdl2 crate with pkg-config and static-link features enabled).

Working:
sdl2-compat (still has a pkg-config error)
SDL2_gfx

Not Working:
SDL2_image
SDL2_mixer
SDL2_ttf

Untested:
SDL2_net
SDL2_sound
anything not marked working/not working

### Steps to reproduce

1. Create a rust project depending on the latest `sdl2` crate and with the following Cargo.toml:
```toml
[package]
name = "sdl-tutorial"

edition = "2024"

[dependencies]

[dependencies.sdl2]
version = "0.38.*"
default-features = false
features = [ "gfx", "use-pkgconfig"]
```
2. Use a flake with the following devshell (notably, using llvm stdenv):
```nix
{
  default = llvmPackages.stdenv.mkDerivation {
    name = "clang-rust-shell";

    nativeBuildInputs = with pkgs; [
      cargo-watch
      llvmPackages.clang-tools
      pkg-config
      rust
      sdl2-compat
      SDL2_gfx
      SDL2_image
      SDL2_mixer
      SDL2_sound
      SDL2_ttf
      xdg-utils
    ];
  };
}
```
3. Try to run using `cargo build`, it should work
4. Add `"image"`, `"mixer"`, or `"ttf"` to the cargo features, build will fail

### Expected behaviour

pkg-config should correctly find and link the SDL2_image, SDL2_mixer, and SDL2_ttf libraries

### Screenshots

_No response_

### Relevant log output

```console
The system library `SDL2_mixer` required by crate `sdl2-sys` was not found.
  The file `SDL2_mixer.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/s7f0ckw8pa6yap3a7kbn01lwy4s2a2gc-sdl2-compat-2.32.56-dev/lib/pkgconfig
      - /nix/store/nqsfw5y15wyxcvxfrmani9bz8pjib07x-SDL2_gfx-1.0.4-dev/lib/pkgconfig
      - /nix/store/dhxkszrsv6c1d9p7igglai4bnf326ba0-SDL2_image-2.8.8/lib/pkgconfig
      - /nix/store/j5q9jj670lv146vy0h8ywg40ygk4k3f8-SDL2_mixer-2.8.1-dev/lib/pkgconfig
      - /nix/store/sm15cs0f79czkyf9vd3f1n53xi758fhc-flac-1.5.0-dev/lib/pkgconfig
      - /nix/store/3wf4jki4azgr6nq6hcikqmv648l5pmcb-fluidsynth-2.4.4-dev/lib/pkgconfig
      - /nix/store/qd0qizxqwma0c531zpjm9f66r422wkjn-libmodplug-0.8.9.0-dev/lib/pkgconfig
      - /nix/store/pp4snpm6vbhvnbj0ihm8yajp14idhv27-libogg-1.3.5-dev/lib/pkgconfig
      - /nix/store/r6yqvdj5wgmrr0g3xjgakqayajvcgzl8-libvorbis-1.3.7-dev/lib/pkgconfig
      - /nix/store/x8jzj386s9pcn3a2ggzp222wx57b4i8d-mpg123-1.32.10-dev/lib/pkgconfig
      - /nix/store/1dakjk5zfb81f0nqc6rmkldrmd8gg04z-opusfile-0.12-dev/lib/pkgconfig
      - /nix/store/hqcn14wxbszrq3w4vcvqs38d32ll0lz7-libopus-1.5.2-dev/lib/pkgconfig
      - /nix/store/283xxjjjmx6fph3p0n6ayf2b087n7fi2-wavpack-5.8.1-dev/lib/pkgconfig
      - /nix/store/ck7i8nxnk74m0ld7ss0ziskjlhl2mlrz-libxmp-4.6.3-dev/lib/pkgconfig
      - /nix/store/ph1q60p3cg4pbvqypk2j89x27408kh07-game-music-emu-0.6.3/lib/pkgconfig
      - /nix/store/8jafv6qwhwyrzpz8f323rqdjxw2qklyz-SDL2_ttf-2.24.0/lib/pkgconfig

  HINT: you may need to install a package such as SDL2_mixer, SDL2_mixer-dev or SDL2_mixer-devel.
```

### Additional context

This *might* be stable-specific, but `pkg-config` is currently the same version in unstable, so probably not.

the pkg-config files for ttf, mixer, and image all share a `Libs.private` field, which creates this error:
```log
Unknown keyword 'Libs.private' in 'SDL2_image.pc'
```
`SDL2_gfx` does not contain this field and does not get an error as a result (although evaluation of the `sdl2-compat` pc does create an error, because the file has an unknown keyword "Provides"). This may be what is causing this issue. If the other libraries I didn't test have this field, they may also have this issue. Of course, I'm no `pkg-config` expert, so it *might* be a coincidence.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.805852.29e290002bff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-unstable, nixpkgs-donottellmetonottellyou"`
 - nixpkgs: `/nix/store/nrfgfqpdc5rdx8dd4h7y60c3h0qi100y-nixos-25.05/nixos`

### Notify maintainers

@NixOS/SDL

@nadiaholmquist @evysgarden @LordGrimmauld @jansol @marcin-serwin @pbsds 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425109
