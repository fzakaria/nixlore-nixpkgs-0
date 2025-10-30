From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/actual: add environmentFile option
Date: Thu, 30 Oct 2025 19:58:56 +0000
Message-ID: <452544.c3469852688@nixpkgs.nixlore.dev>
In-Reply-To: <452544@nixpkgs.nixlore.dev>
References: <452544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452544#issuecomment-3469852688
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, the reason I requested a review from you is because you merged a PR that had a similar topic in #440038, and the maintainers didn't show up for two weeks, and it's a quick to review change.

I'm sorry, but neither @PatrickDaG nor I were requested for review on this PR until just **3 hours** before this was merged. I think I speak for both of us when I say that we do our best in maintaining our packages and modules. Unfortunately, in this short time-span neither of us had a chance to even notice it, since we both have to catch up on all of this stuff after work hours. (Unfortunately we cannot monitor all incoming PRs)

Now unfortunately, I would actually have had some thoughts about this. I think this could have been solved better with `utils.genJqSecretsReplacementSnippet` which is a lot more flexible, instead of introducing the harder to use `environmentFile` option. So I would actually be in favor of reverting this but due to the upcoming 25.11 release we are now currently in a phase that restricts breaking changes - and technically reverting would now constitute a breaking change.

Now we could still switch to the aforementioned utility while keeping the introduced environmentFile option, but IMO this now forces us into a potentially suboptimal solution.

What are your thoughts on this @PatrickDaG @gepbird @pyrox0  ?
