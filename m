From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Wed, 04 Nov 2026 13:26:45 +0000
Message-ID: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built on top of #582140 (for up-to-date dart / imgui ).

This PR brings in the `magnum` graphics engine:
- Github: [mosra/magnum](https://github.com/mosra/magnum/)
- Website: https://magnum.graphics/

It is a popular multi-platform light­weight and mod­u­lar C++11/C++14 graph­ics mid­dle­ware library for games and data visu­al­iz­a­tion. It is widely used by games, robotics and scientific visualizers, and is much lighter and more flexible to other game engines (unity, unreal, etc).

The magnum engine is organized as follows:
- [mosra/corrade](https://github.com/mosra/corrade): cross-platform utility library (plugin loading, path management, signal-slot system, stl-like containers, etc)
- [mosra/magnum](https://github.com/mosra/magnum): the core of the graphics engine with support for SDL2/Glfw/OpenGL/WebGL/Vulkan. It iself exposes a plugin system based on `corrade` to make the engine highly customizable
- [mosra/magnum-plugins](https://github.com/mosra/magnum-plugins): core plugins that cover most use-cases (assimp mesh loading, loaders for most images/mesh types, audio support, etc)
- [mosra/magnum-integration](https://github.com/mosra/magnum-integration): integration with popular libraries such as `imgui`, `bullet`, `dartsim`, etc)
- [mosra/magnum-extras](https://github.com/mosra/magnum-extras): extra functionnalities, playground. Needed by some of `magnum-examples` examples.
- [mosra/magnum-examples](https://github.com/mosra/magnum-examples): examples making use of most plugins / core functionalities that we can use to conveniently test the ecosystem.

I personally rely on it in my team's robotics framework [mc-rtc](https://jrl-umi3218.github.io/mc_rtc/) for which I maintain a nix overlay in [mc-rtc/nixpkgs](https://github.com/mc-rtc/nixpkgs). There I maintain an `mc-rtc-magnum` application that relies on `magnum` to visualize the state of our robots with an interactive gui based on `imgui` (cf image for example).

https://github.com/user-attachments/assets/415e9e24-c298-4afa-b84f-c0512fe3d2e8

I already have had a first version packaged in my overlay ([here](https://github.com/mc-rtc/nixpkgs/tree/main/pkgs/3rd-party/magnum)) that I have been using reliably for over 6 months, and I tested the changes made here against it too (mc-rtc/nixpkgs#125). This PR is a generalization of this initial work, with additional support for all plugins in `magnum-plugins`, `magnum-integration` and `magnum-extras`, and all examples in `magnum-examples`. Besides the (optional) `basis-universal` dependency, all other dependencies are already in `nixpkgs`, and `magnum` is happy enough to build against the latest versions of everything.

**TL;DR:** Tested on `x86_64-linux` where the core engine, all plugins, and all examples build and run`*`

`*` with a few execeptions:
- `magnum`:
  - `withVulkan = true` => failing unit test (I have not investigated yet)
  - I patched / disabled a few tests => mostly things not meant to be run from within a root sandbox
- `magnum-examples`:
  -  `FreeFont` text (upstream HiDPI issue?)

The last release was 6 years ago, since then it has more been a rolling-release. I went with the recommended `<previous_release>-unstable-<commit_date>` pattern for the version name. Everything works on master.

A few question/remarks on the PR itself:
- I tried to implement a `magnum.withPlugins` pattern to support optional dependencies:
  - `magnum` detects plugins w.r.t where its own libraries are installed, with no existing mechanism to change lookup paths for plugins. This means we need to `symlinkJoin` `magnum` and its plugin into a single store path. However doing a naive `symlinkJoin` derivation looses all `propagatedBuildInputs`. I landed on doing 67e974e8e5cc3ef5962e1b4d7f576ce0ad2ed83e which works, but I'm not sure if this is the right approach.
  - Also, to support loading plugins for unit tests, it needs to build sub-components using the `withPlugins` pattern. E.g `magnum-integration` does not build against `magnum`, but rather against
    ```nix
     magnumWithPlugins = magnum.withPlugins [
    (magnum-plugins.override {
      withAssimpImporter = withDartIntegration; # needed for tests
    })
    ];
    ```
    This feels odd / wrong to do so?
  - `magnum-extras` : similarly it ships a `./result/bin/magnum-ui-gallery` that needs plugins
- I haven't yet considered which plugins/integrations ought to be on by default. I'm leaning towards
  - `magnum`: build by default with support for all of `magnum-examples`
  - `magnum-plugins`: consider the most useful ones for the community
  - `magnum-integration`: same as `magnum-plugins`

To test, the easiest is to build `magnum-examples` and run the generated binaries.

Regarding other platform supports, `mc-rtc-magnum` builds on `darwin`, but I currently don't have a machine to test whether running it actually works.

@nim65s would you mind doing a first review ?

@mosra FYI this is the nix packaging effort I was mentioning in https://github.com/mosra/magnum/issues/691

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583190
base-commit: 023819ab4ccf7eb15446c86edb15bfa5b469411a
