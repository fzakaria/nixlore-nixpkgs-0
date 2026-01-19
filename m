From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-textobjects: unbreak
Date: Mon, 19 Jan 2026 13:11:33 +0000
Message-ID: <477651.c3768271030@nixpkgs.nixlore.dev>
In-Reply-To: <477651@nixpkgs.nixlore.dev>
References: <477651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477651#issuecomment-3768271030
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well. That means it breaks for people using the legacy plug-in now 🙃.
> 
> Perhaps there should be a `treesitter-textobjects-legacy` as well.

We cannot create a different entry for every plugin that supports legacy and new versions. You should use an overlay instead:

```nix
final: prev: {
  vimPlugins = prev.vimPlugins // {
    nvim-treesitter-textobjects = prev.vimPlugins.nvim-treesitter-textobjects.overrideAttrs {
      dependencies = [ final.vimPlugins.nvim-treesitter-legacy ];
    };
  };
}
```

We probably shouldn't specify treesitter version if a plugin supports both of them
