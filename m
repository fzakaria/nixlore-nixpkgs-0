From: "spencerjanssen" <spencerjanssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/github-runner: nodeRuntimes option has no effect
Date: Thu, 21 Aug 2025 00:43:03 +0000
Message-ID: <434830.c3208559321@nixpkgs.nixlore.dev>
In-Reply-To: <434830@nixpkgs.nixlore.dev>
References: <434830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434830#issuecomment-3208559321
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The conditional override introduced in #286063 unfortunately doesn't work. `old` [doesn't contain any default arguments](https://github.com/NixOS/nixpkgs/issues/66546), so `hasAttr` returns false.
> 
> https://github.com/NixOS/nixpkgs/blob/7dfc1fef7295f212aaee7c5c2663304661f53f0f/nixos/modules/services/continuous-integration/github-runner/service.nix#L45-L47
> 
> I usually work around this with `lib.functionArgs`.
> 
> ```nix
> lib.hasAttr "nodeRuntimes" (lib.functionArgs cfg.package.override)
> ```

Thanks for the tip! I tried to write a fix but it was beyond my Nix language knowledge.

> Given that `nodeRuntimes` was added way back in August 2023, I think it's reasonable to remove this conditional entirely.

I'm inclined to create a PR which restores `nodeRuntimes` to the intended behavior via `functionArgs`, simply because I don't feel that I have the authority to change the backwards compatibility story.

IMO #434377 can be merged with or without a fix for `nodeRuntimes`.
