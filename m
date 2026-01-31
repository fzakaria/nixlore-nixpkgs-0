From: "KneeCapStealer" <KneeCapStealer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-language-server: error "ABIs don't match!" in neovim
Date: Sat, 31 Jan 2026 17:16:26 +0000
Message-ID: <485668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485668
X-GitHub-Login: KneeCapStealer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When starting neovim, configured via nixvim.
The hls fails to launch when entering a Haskell file.

In my project I am using cabal, together with ghc912.

### Steps to reproduce

- Using nix flake unstable
- devshell via. direnv: `echo use flake > .envrc && direnv allow`
```nix
{
  description = "Haskell test game";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { nixpkgs, ... }:
  let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    lib = pkgs.lib;
  in
  {
    formatter.${system} = pkgs.nixfmt-rfc-style;

    devShells.${system}.default = pkgs.mkShell {
      packages = with pkgs; [
        haskell.compiler.ghc912
        haskellPackages.cabal-install
        haskell.compiler.ghc912.llvmPackages.llvm
        haskellPackages.implicit-hie
        haskellPackages.ormolu
        haskellPackages.hlint

        # This is for sdl 3.4
        ((sdl3.override { x11Support = false; }).overrideAttrs (oldAttrs: {
          version = "3.4.0"; 
          src = fetchFromGitHub {
            owner = "libsdl-org";
            repo = "SDL";
            tag = "release-3.4.0";
            hash = "sha256-/A1y/NaZVebzI58F4TlwtDwuzlcA33Y1YuZqd5lz/Sk=";
          };

          postPatch =
              # Tests timeout on Darwin
              lib.optionalString true ''
                substituteInPlace test/CMakeLists.txt \
                  --replace-fail 'set(noninteractive_timeout 10)' 'set(noninteractive_timeout 30)'
              ''
              + lib.optionalString true ''
                substituteInPlace src/dialog/unix/SDL_zenitymessagebox.c \
                  --replace-fail '"zenity"' '"${lib.getExe zenity}"'
                substituteInPlace src/dialog/unix/SDL_zenitydialog.c \
                  --replace-fail '"zenity"' '"${lib.getExe zenity}"'
              '';

        }))
        # sdl 3.4 dependecies
        pkg-config
        alsa-lib
        jack2
        pipewire
        pulseaudio
        libdrm
        libgbm
        wayland
        libffi
        libGL
        libxkbcommon
        libdecor
        libusb1
      ];
    };
  };
}
```
- Create a cabal project, and start neovim in a Haskell file
Neovim lsp config:
```nix
{ lib, pkgs, ... }:
let
  helpers = lib.nixvim;
in
{
  plugins.lspconfig.enable = true;

  lsp.servers = {
    "*".config = {
      capabilities = helpers.mkRaw "require('cmp_nvim_lsp').default_capabilities()";
    };
    nixd.enable = true;
    zls = {
      enable = true;
      config = {
        enable_build_on_save = true;
        build_on_save_step = "check";
      };
    };
    glsl_analyzer.enable = true;
    basedpyright.enable = true;
    clangd = {
      enable = true;
      package = pkgs.llvmPackages_latest.clang-tools;
    };
    hls = {
      enable = true;
      package = pkgs.haskell-language-server.override { supportedGhcVersions = [ "912" "910" ]; };
    };
 };
}
```
- The lsp fails with exit code 1 and signal 0

### Expected behaviour

hls should start, instead of exiting with an error

### Screenshots

_No response_

### Relevant log output
```console
[ERROR][2026-01-31 17:52:16] ...p/_transport.lua:36	"rpc"	"haskell-language-server-wrapper"	"stderr"	"2026-0"
[ERROR][2026-01-31 17:52:16] ...p/_transport.lua:36	"rpc"	"haskell-language-server-wrapper"	"stderr"	"1-31T16:52:16.275982Z | Debug | "
[ERROR][2026-01-31 17:52:16] ...p/_transport.lua:36	"rpc"	"haskell-language-server-wrapper"	"stderr"	"/nix/sto"
[ERROR][2026-01-31 17:52:16] ...p/_transport.lua:36	"rpc"	"haskell-language-server-wrapper"	"stderr"	"re/n1yfgg"
[ERROR][2026-01-31 17:52:16] ...p/_transport.lua:36	"rpc"	"haskell-language-server-wrapper"	"stderr"	"69q0idh36x"
[ERROR][2026-01-31 17:52:16] ...p/_transport.lua:36	"rpc"	"haskell-language-server-wrapper"	"stderr"	"rfyx5vzx1"
[ERROR][2026-01-31 17:52:16] ...p/_transport.lua:36	"rpc"	"haskell-language-server-wrapper"	"stderr"	"g1y4mza-gh"
[ERROR][2026-01-31 17:52:16] ...p/_transport.lua:36	"rpc"	"haskell-language-server-wrapper"	"stderr"	"c-9.12.2/bin"
[ERROR][2026-01-31 17:52:16] ...p/_transport.lua:36	"rpc"	"haskell-language-server-wrapper"	"stderr"	"/ghc --print-lib"
[ERROR][2026-01-31 17:52:16] ...p/_transport.lua:36	"rpc"	"haskell-language-server-wrapper"	"stderr"	"dir\n"
[ERROR][2026-01-31 17:52:16] ...p/_transport.lua:36	"rpc"	"haskell-language-server-wrapper"	"stderr"	"\27[0;31mGHC ABIs don't match!\27[0m\n"
[ERROR][2026-01-31 17:52:16] ...p/_transport.lua:36	"rpc"	"haskell-language-server-wrapper"	"stderr"	"\27[0;31m\27[0m\n"
[ERROR][2026-01-31 17:52:16] ...p/_transport.lua:36	"rpc"	"haskell-language-server-wrapper"	"stderr"	"\27[0;31mExpected: ghc-9.12.2:cc933b64fc1fbe71c7840c2ab9fe9acd template-haskell-2.23.0.0:1eb15012c20fadded745174ff3c5e912\27[0m\n"
[ERROR][2026-01-31 17:52:16] ...p/_transport.lua:36	"rpc"	"haskell-language-server-wrapper"	"stderr"	"\27[0;31mGot:      ghc-9.12.2:bbed4f441ef45bc5960eee0afb8f19d2 template-haskell-2.23.0.0:8c7cc2c26da72cd2275b1b23b2c960ae\27[0m\n"
[ERROR][2026-01-31 17:52:16] ...m/lsp/client.lua:1051	"LSP[hls]"	"on_error"	{ code = "INVALID_SERVER_JSON", err = "Expected value but found unexpected end of string at character 204" }
```
### Additional context

Hls used to work fine, I used to be on the following ref: `github:nixos/nixpkgs?ref=nixos-25.11`, but after updating flakes it broke there, and is also broken on unstable.

When running `:checkhealth` everything is working as normal.
Here are the capabilities:
```yaml
- hls:
  - capabilities: {
      textDocument = {
        completion = {
          completionItem = {
            commitCharactersSupport = true,
            deprecatedSupport = true,
            insertReplaceSupport = true,
            insertTextModeSupport = {
              valueSet = { 1, 2 }
            },
            labelDetailsSupport = true,
            preselectSupport = true,
            resolveSupport = {
              properties = { "documentation", "additionalTextEdits", "insertTextFormat", "insertTextMode", "command" }
            },
            snippetSupport = true,
            tagSupport = {
              valueSet = { 1 }
            }
          },
          completionList = {
            itemDefaults = { "commitCharacters", "editRange", "insertTextFormat", "insertTextMode", "data" }
          },
          contextSupport = true,
          dynamicRegistration = false,
          insertTextMode = 1
        }
      }
    }
  - cmd: { "haskell-language-server-wrapper", "--lsp" }
  - filetypes: haskell, lhaskell
  - root_dir: <function @/nix/store/jj6kh1vn5g3bylvavvb2ay71c7n7py17-vim-pack-dir/pack/myNeovimPackages/start/nvim-lspconfig/lsp/hls.lua:21>
  - settings: {
      haskell = {
        cabalFormattingProvider = "cabal-fmt",
        formattingProvider = "ormolu"
      }
    }

```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7, NixOS, 26.05 (Yarara), 26.05.20260126.bfc1b8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.1+1`
 - nixpkgs: `/nix/store/12azrzlywd7jmsg1q9n4dpqqgb33p2wl-source`

### Notify maintainers

@maralorn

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
GitHub: https://github.com/NixOS/nixpkgs/issues/485668
