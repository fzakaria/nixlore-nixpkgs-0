From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update on 2025-11-24
Date: Tue, 25 Nov 2025 20:33:25 +0000
Message-ID: <464616.c3577474365@nixpkgs.nixlore.dev>
In-Reply-To: <464616@nixpkgs.nixlore.dev>
References: <464616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464616#issuecomment-3577474365
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzx9
```nix
{ ... }:
(_: prev: {
  vimPlugins = prev.vimPlugins // {
    lualine-nvim = prev.neovimUtils.buildNeovimPlugin {
      luaAttr = prev.luaPackages.lualine-nvim.overrideAttrs {
        knownRockspec =
          (prev.fetchurl {
            url = "mirror://luarocks/lualine.nvim-scm-1.rockspec";
            sha256 = "01cqa4nvpq0z4230szwbcwqb0kd8cz2dycrd764r0z5c6vivgfzs";
          }).outPath;
        src = prev.fetchFromGitHub {
          owner = "nvim-lualine";
          repo = "lualine.nvim";
          rev = "47f91c416daef12db467145e16bed5bbfe00add8";
          hash = "sha256-OpLZH+sL5cj2rcP5/T+jDOnuxd1QWLHCt2RzloffZOA=";
        };
      };
    };
  };
})
```
