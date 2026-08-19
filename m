From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: more discoverability for plugin type option
Date: Wed, 19 Aug 2026 05:14:26 +0000
Message-ID: <552442.c5337828281@nixpkgs.nixlore.dev>
In-Reply-To: <552442@nixpkgs.nixlore.dev>
References: <552442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552442#issuecomment-5337828281
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @teto One thing I discovered when porting the existing code comments over to `nixdoc` supported documentation is that adding the docs to the `wrapper.nix` file did not result in them being picked up when running `nixdoc` against `wrapper.nix`, so I developed the docs in the `all-packages.nix` file where `wrapNeovimUnstable` was being picked up as a function and the docs would therefore be rendered. This feels less than ideal since documenting everything in `all-packages.nix` feels really bloaty and the docs are much farther away from the actual definition of the function so drift may occur.
> 
> I left my changes in `all-packages.nix` for now, but maybe we want to move them into `wrapper.nix` so that they live where I think they should even if `nixdoc` doesn't pick them up (yet?).

Feels like a nuisance to have them in `all-packages` atm, imo. People should generally try to avoid touching that file and docstrings shouldn't be added there to become tech debt.
