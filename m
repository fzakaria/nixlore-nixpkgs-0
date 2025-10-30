From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/actual: add environmentFile option
Date: Thu, 30 Oct 2025 20:37:20 +0000
Message-ID: <452544.c3470031584@nixpkgs.nixlore.dev>
In-Reply-To: <452544@nixpkgs.nixlore.dev>
References: <452544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452544#issuecomment-3470031584
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sorry, but neither @PatrickDaG nor I were requested for review on this PR until just 3 hours before this was merged. I think I speak for both of us when I say that we do our best in maintaining our packages and modules. Unfortunately, in this short time-span neither of us had a chance to even notice it, since we both have to catch up on all of this stuff after work hours. (Unfortunately we cannot monitor all incoming PRs)

You're absolutely right, my apologies. I just looked at the PR being open for 2 weeks and the awaiting review next to your names, I forgot that the automatic reviewer request doesn't work for NixOS module and I manually requested your review.

> Now unfortunately, I would actually have had some thoughts about this. I think this could have been solved better with utils.genJqSecretsReplacementSnippet which is a lot more flexible, instead of introducing the harder to use environmentFile option. So I would actually be in favor of reverting this but due to the upcoming 25.11 release we are now currently in a phase that restricts breaking changes - and technically reverting would now constitute a breaking change.

I'm happy to hear there's a standard and more easy to use `genJqSecretsReplacementSnippet` utility and I'm surprised there are not many uses of it considering it's 6 years old. In https://github.com/NixOS/nixpkgs/pull/395551 I implemented a very similar secret management solution, but the downside was that we ended up with many secret files (at least with `agenix`, I'm sure it's better with `sops-nix`), and when the upstream added environment variable support, I added an option for it which we are using. Currently both options exist for giving secrets to the module.

I think for `actual` we can definitely use `utils.genJqSecretsReplacementSnippet`, but some people may prefer using an environment file instead and I don't see a big problem or maintainance burden of keeping both.

I don't have that strong of an opinion on it, if you think only using `utils.genJqSecretsReplacementSnippet` is the best, it's fine by me and feel free to revert this.
