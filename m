From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Thu, 18 Dec 2025 18:11:01 +0000
Message-ID: <472119.r3594294569@nixpkgs.nixlore.dev>
In-Reply-To: <472119@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#pullrequestreview-3594294569
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After trying to use https://github.com/NixOS/nixpkgs/pull/470883, it is clear to me that migrating is not easy.

I'm curious what parts you use that are not clear from their README. I created https://github.com/nix-community/nixvim/pull/4084 in nixvim for migrating from master to main and it seemed pretty straight forward for the base functionality. Some things used to be handled by the plugin have been upstreamed to neovim and just require you to do outside of the plugin config table  for starting the highlighting/indenting/etc. I did not have a very big treesitter config though so didn't need to mess with much. 

I do know there are FEATURES that are missing with the rewrite, though... like incremental selection and treesitter-refactor plugins because of the API changes. 

Reading through some of the removed functionality and the "work in progress" on ancillary projects that depended on the current "master" API does make this have value, though. 

> I propose deprecating nvim-treesitter-legacy right before 26.04, then dropping it after 26.11, together with all non-updated plugins.

What does "non-updated plugins" mean ? There are many plugins that don't need to keep pushing new versions because they are API stable and "just work". 

> I am not sure whether we want to keep updating grammars for the legacy version, or not touch that directory at all.

No, this should be a frozen in time thing like upstream is treating it, imo.
