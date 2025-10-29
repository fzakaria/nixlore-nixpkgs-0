From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openai: 1.101.0 -> 2.6.0
Date: Wed, 29 Oct 2025 23:32:49 +0000
Message-ID: <447050.c3465072303@nixpkgs.nixlore.dev>
In-Reply-To: <447050@nixpkgs.nixlore.dev>
References: <447050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447050#issuecomment-3465072303
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We're stuck in a catch-22 -- several packages need to be updated together, but there will be a large number of broken builds that need to be checked (and fixed or upgraded).
> 
> Here's the minimum set of commits I've needed before I can touch the langchain updates (read from the bottom up):
> 
> ```
> python3Packages.instructor: relax dependencies on jiter and openai
> python3Packages.instructor: fix github tag expression
> python3Packages.openai: 1.101.0 -> 2.6.0
> python3Packages.anthropic: 0.62.0 -> 0.71.0
> python3Packages.jiter: 0.8.2 -> 0.11.1
> python3Packages.inline-snapshot: 0.24.0 -> 0.31.0
> ```
> 
> I'm going to target my updates at staging. It will probably rebuild 2500+ packages. If you land openai and jiter onto staging in the near-term, I can push my updates without those two.
> 
> @GaetanLepage what do you think?

2500 is actually too many for `master`. Going through `staging` might be the only solution in this case.
