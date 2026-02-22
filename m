From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.telescope-nvim: add plenary-nvim dependency
Date: Sun, 22 Feb 2026 19:43:30 +0000
Message-ID: <492746.c3941595173@nixpkgs.nixlore.dev>
In-Reply-To: <492746@nixpkgs.nixlore.dev>
References: <492746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492746#issuecomment-3941595173
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this on `master` with the following:
```nix
neovim.override {
  configure = {
    packages.myPlugins = with vimPlugins; {
      start = [
        telescope-nvim
      ];
    };
  };
}
```
- Start nvim.
- `:lua =require('plenary.path')`

Outputs:
```
{
  __concat = <function 1>,
  __div = <function 2>,
  __index = <function 3>,
  __tostring = <function 4>,
  _fs_filename = <function 5>,
  ... [remaining output omitted for brevity]
}
```
This is definitely not a nixpkgs issue.
