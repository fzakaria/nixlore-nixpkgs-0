From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimplugin-go.nvim
Date: Tue, 06 Jan 2026 15:33:23 +0000
Message-ID: <476883.c3715152320@nixpkgs.nixlore.dev>
In-Reply-To: <476883@nixpkgs.nixlore.dev>
References: <476883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476883#issuecomment-3715152320
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a stab at trying to package `guihua.lua`, but `vimplugin-go.nvim` still fails to build.

```nix
{ pkgs }:
pkgs.vimUtils.buildVimPlugin {
  pname = "guihua-lua";
  version = "2025-11-12";
  src = pkgs.fetchFromGitHub {
    owner = "ray-x";
    repo = "guihua.lua";
    rev = "master";
    hash = "sha256-9iFqh12orsGnQniDloO+aXoBYuTqOW4pGHi3LBB2m4Q=";
  };

  buildPhase = ''
    cd lua/fzy
    make
    cd ../..
  '';

  nvimSkipModule = [
    "fzy.fzy-lua-native"
    "guihua.ts_obsolete.fold"
    "guihua.ts_obsolete.locals"
    "guihua.ts_obsolete.parsers"
    "guihua.ts_obsolete.query"
    "guihua.ts_obsolete.ts_utils"
    "guihua.ts_obsolete.tsrange"
  ];
}
```

```
> Require check failed for the following modules:
>   - go.fixplurals
>   - go.ts.utils
>
> Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
```
