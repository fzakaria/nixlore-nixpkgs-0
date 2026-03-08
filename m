From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emscripten: emscan-deps is required to build C++20 module but it's missing
Date: Sun, 08 Mar 2026 05:06:03 +0000
Message-ID: <497816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497816
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

emscan-deps is required to build C++20 module but it's missing.
```
 [1/44] Scanning /Users/masato/Documents/WASM_tetris_cpp20/src/core/Command.cppm for CXX dependencies

FAILED: [code=127] CMakeFiles/core.dir/src/core/Command.cppm.o.ddi 

"/nix/store/cb5gbpislyzldkq62mcr10fhkw2dd3ys-emscripten-4.0.23/share/emscripten/emscan-deps" -format=p1689 -- /nix/store/cb5gbpislyzldkq62mcr10fhkw2dd3ys-emscripten-4.0.23/share/emscripten/em++  -isystem /nix/store/xz72r7j7cdj7gmzirdg1gmrv6awb61vp-tl-expected-1.1.0/include -isystem /nix/store/xz72r7j7cdj7gmzirdg1gmrv6awb61vp-tl-expected-1.1.0/share -O3 -DNDEBUG -std=c++20 -x c++ /Users/masato/Documents/WASM_tetris_cpp20/src/core/Command.cppm -c -o CMakeFiles/core.dir/src/core/Command.cppm.o -MT CMakeFiles/core.dir/src/core/Command.cppm.o.ddi -MD -MF CMakeFiles/core.dir/src/core/Command.cppm.o.ddi.d > CMakeFiles/core.dir/src/core/Command.cppm.o.ddi.tmp && mv CMakeFiles/core.dir/src/core/Command.cppm.o.ddi.tmp CMakeFiles/core.dir/src/core/Command.cppm.o.ddi

sh: line 1: /nix/store/cb5gbpislyzldkq62mcr10fhkw2dd3ys-emscripten-4.0.23/share/emscripten/emscan-deps: No such file or directory
```

I tried patch like this to generate emscan-deps correctly. It works fine.

```
{
  description = "A C++ project with SDL2 and other dependencies";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        customEmscripten = pkgs.emscripten.overrideAttrs (oldAttrs: {
          postInstall = (oldAttrs.postInstall or "") + ''
            # 1. $out/bin に emscan-deps の実行可能ラッパーを作成し、必要な環境変数を注入する
            makeWrapper $out/share/emscripten/emscan-deps.py $out/bin/emscan-deps \
              --set NODE_PATH "$nodeModules" \
              --set EM_EXCLUSIVE_CACHE_ACCESS "1" \
              --set PYTHON "${pkgs.python3}/bin/python" \
              --run "source $out/share/emscripten/locate_cache.sh"

            # 2. CMake (Emscripten.cmake) が見つけられるように、share/emscripten 配下にもシンボリックリンクを配置する
            ln -s $out/bin/emscan-deps $out/share/emscripten/emscan-deps
          '';
        });
      in
      {
        devShells.default = pkgs.mkShell {
          # コンパイルを実行するマシン上で動くツール群
          # clang-toolsがないとC++20の標準ライブラリのヘッダファイルが見つからないらしい
          # https://discourse.nixos.org/t/aarch64-darwin-c-cstddef-not-found/62523
          nativeBuildInputs = with pkgs; [
            cmake
            pkg-config
            llvmPackages.clang-tools
            ninja
            customEmscripten
          ];

          # リンク対象となるライブラリ群
          buildInputs = with pkgs; [
            entt
            gtest
            SDL2
            SDL2_image
            SDL2_mixer
            SDL2_ttf
            tl-expected
            boost
          ];

          shellHook = ''
            export CMAKE_GENERATOR=Ninja
          '';
        };
      }
    );
}
```

https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/development/compilers/emscripten/default.nix#L166
I think line 119 should be fix.


### Steps to reproduce

1. add "emscripten" package to flake.nix
2. nix develop
3. generate cmake configuration that uses C++20 module

### Expected behaviour

wrapper of emscan-deps should be generated

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ibkqqv0s59z3yalkc3y1gw4aiscwhxkp-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/497816
