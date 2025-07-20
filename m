From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify our stance on `nixpkgs-review`
Date: Sun, 20 Jul 2025 19:39:47 +0000
Message-ID: <426408.c3094728956@nixpkgs.nixlore.dev>
In-Reply-To: <426408@nixpkgs.nixlore.dev>
References: <426408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426408#issuecomment-3094728956
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some people simply can't run nixpkgs-review on their local machine due to memory limitations

I was actually one of the people affected by this, however I quickly found out that it had nothing to do with `nixpkgs-review`. I was failing evaluation even with `nix-index`, and even just plain old Nix. Whether this issue is due to Nix, Nixpkgs, or both is unclear, but it's not something that falls onto `nixpkgs-review`. I eventually did manage to fix the issue but I required tuning the systemd service of the nix daemon to make it happen, particularly when it came to memory thresholds and I/O behaviour.

> Most PRs are for leaf packages, where dependencies aren't a concern

I agree with this, in particular because `nixpkgs-review` will take an extraneously long amount of time to provide results when it could've been done in seconds through other methods. I don't think this really boils down to the tool though, but rather people's misuse of it.

In my opinion, I think it would be good to provide steps for how to test PRs that do not involve `nixpkgs-review` at all. We can (and maybe should) still mention `nixpkgs-review` as another option, but it would be good to also teach a different way to pull and test PRs that does not involve needing to use `nixpkgs-review pr ...`. The tool is good, and yes it also has limitations and sometimes is misused, but I still think it has a useful purpose in _some_ situations. Clarifying that rather than "one or the other" seems more useful to me overall.
