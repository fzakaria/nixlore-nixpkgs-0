From: "archie-judd" <archie-judd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.neotest: neotest cannot find treesitter parsers after treesitter master -> main update
Date: Mon, 19 Jan 2026 16:30:33 +0000
Message-ID: <479333.c3769227878@nixpkgs.nixlore.dev>
In-Reply-To: <479333@nixpkgs.nixlore.dev>
References: <479333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479333#issuecomment-3769227878
X-GitHub-Login: archie-judd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> to avoid future regressions, could we interest you in running the tests in nixpkgs for neotest ? There are examples like
> 
> [nixpkgs/pkgs/development/lua-modules/overrides.nix](https://github.com/NixOS/nixpkgs/blob/55200bcac3191153d46af97ecd446520c03ea32a/pkgs/development/lua-modules/overrides.nix#L1005)
> 
> Line 1005 in [55200bc](/NixOS/nixpkgs/commit/55200bcac3191153d46af97ecd446520c03ea32a)
> 
>  rocks-nvim = prev.rocks-nvim.overrideAttrs (oa: {

I re-enabled subprocess_spec.lua removed [here](https://github.com/NixOS/nixpkgs/blob/55200bcac3191153d46af97ecd446520c03ea32a/pkgs/development/lua-modules/overrides.nix#L853) and the tests pass - that was removed for a separate issue. 

However, those tests don't cover the parser visibility bug I reported. A proper regression test would need to verify that treesitter parsers are available in neotest's subprocess, which would be new test coverage. I don't think that's in scope for me right now, but happy to help if someone wants to pair on it. Ideally such a test would live in neotest rather than nix, so I'll suggest that one is added.

Shall I open a PR to un-remove the subprocess_spec.lua test in the check phase?
