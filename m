From: "wadeduvall" <wadeduvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-textobjects: 0-unstable-2025-10-31 -> 0-unstable-2025-12-27
Date: Sun, 04 Jan 2026 12:48:09 +0000
Message-ID: <475611.c3708058540@nixpkgs.nixlore.dev>
In-Reply-To: <475611@nixpkgs.nixlore.dev>
References: <475611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475611#issuecomment-3708058540
X-GitHub-Login: wadeduvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an overlay if you want to use the new plugin:

```
  textobject-fix = final: prev: {
    vimPlugins =
      prev.vimPlugins
      // {
        nvim-treesitter-textobjects = prev.vimUtils.buildVimPlugin {
          pname = "nvim-treesitter-textobjects";
          version = "0-unstable-2025-12-27";
          src = prev.fetchFromGitHub {
            owner = "nvim-treesitter";
            repo = "nvim-treesitter-textobjects";
            rev = "ecd03f5811eb5c66d2fa420b79121b866feecd82";
            hash = "sha256-mMxCAkrGqTstEgaf/vwQMEF7D8swH3oyUJtaxuXzpcs=";
          };
          meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects/";
          meta.hydraPlatforms = [];
        };
      };
  };
```
