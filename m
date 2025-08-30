From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/vim: fix instructions on vim-plugins-updater update
Date: Sat, 30 Aug 2025 10:47:12 +0000
Message-ID: <438307.r3171002932@nixpkgs.nixlore.dev>
In-Reply-To: <438307@nixpkgs.nixlore.dev>
References: <438307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438307#pullrequestreview-3171002932
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Implementing this in the update script is problematic because we have to check for both `mini.nvim` and `mini-nvim`. The docstring for that method clearly says that it checks by plugin name inside the input file

https://github.com/NixOS/nixpkgs/blob/9dca748497d35dc11bc91579d80c4e502744c0ac/maintainers/scripts/pluginupdate-py/pluginupdate.py#L481-L482

This is because we can have multiple plugins with the same URL, but with different names

https://github.com/NixOS/nixpkgs/blob/9dca748497d35dc11bc91579d80c4e502744c0ac/pkgs/applications/editors/vim/plugins/vim-plugin-names#L461-L462

I think providing more context in docs is enough

P.S. that docstring should be changed from mentioning URI to mentioning plugin's name in generated.nix file. I am not sure why I wrote URI there, but it clearly not correct

Reviewed-by: PerchunPak <PerchunPak@users.noreply.github.com>
