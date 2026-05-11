From: "hallettj" <hallettj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: fix to allow overlay changes to affect queries packages
Date: Mon, 11 May 2026 21:32:22 +0000
Message-ID: <516929.c4425359602@nixpkgs.nixlore.dev>
In-Reply-To: <516929@nixpkgs.nixlore.dev>
References: <516929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516929#issuecomment-4425359602
X-GitHub-Login: hallettj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all the feedback everyone!

@PerchunPak I made the change to remove the `.src` reference. I agree, that is the less surprising option. Thanks for verifying that it does not change `.withAllGrammars`!

@mrcjkb I don't see a good way to patch the queries packages individually. The problem is that the recommended use is to install either the `withAllGrammars` meta-package, or to use `withPlugins` to build a custom meta-package. Both cases reference queries packages via local variables in `pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix`, and those are the references that are currently defined via `super`.
