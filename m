From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.go-nvim: add guihua-lua to dependencies
Date: Wed, 07 Jan 2026 17:48:20 +0000
Message-ID: <477519.r3636070764@nixpkgs.nixlore.dev>
In-Reply-To: <477519@nixpkgs.nixlore.dev>
References: <477519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477519#pullrequestreview-3636070764
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall LGTM, minor nits on naming consistency with generated shared library and a comment fix. 

Naming suggestion can be ignored, but think we should clarify the comment appropriately. 

Generated file structure looks the same as mine in the plugin update. 

I had this:
```nix
guihua-lua = super.guihua-lua.overrideAttrs {
    checkInputs = [ self.nvim-treesitter ];
    buildPhase = ''
      pushd lua/fzy
      make
      popd
    '';
    nvimSkipModules = [
      # NOTE: `.init` fails to find `init.lua`
      # We can require the `init.lua` fine though
      "fzy.fzy-lua-native"
    ];
  };
```

But, I don't mind having the dedicated `drv` for the lib itself.
