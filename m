From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Mon, 22 Sep 2025 14:08:15 +0000
Message-ID: <445120.r3252650158@nixpkgs.nixlore.dev>
In-Reply-To: <445120@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#pullrequestreview-3252650158
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for putting so much effort into modernizing this. I admit I was holding off on a lot of this stuff until the next version of Idris2 was released in hopes of keeping the upstream Nix stuff and the stuff in nixpkgs roughly in step with each other (as of the latest release), but Idris2 releases are far enough apart that I think you're right to make these changes now.

It does look like some of your commits could be rebased/squashed to me. I appreciate it being broken up into multiple commits, but some commits produce broken intermediate results until future commits are applied (I think often a sign that the two could be squashed) and a couple of commits feel like afterthroughts of previous commits. I think I see more like 7 or 8 commits there rather than 12.

I have left a few comments inline and I have one high level question:
Why introduce the unwrapped/wrapped pattern here? I know this means you don't need to rebuild the unwrapped derivation to change the wrapped one, but is that the only gain in this case or are there other reasons?

I mainly work on my Darwin machine so I might have more questions or requests for you once you've fixed Darwin builds (my inline comment about `dylib`s) but overall I want to stress that I see mostly things I am immediately in favor of here.
