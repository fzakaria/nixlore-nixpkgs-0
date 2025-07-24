From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 15:53:50 +0000
Message-ID: <428076.c3113998645@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3113998645
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder whether we should do all our Eval with the version that is closest to the minimum, aka 2.3 now or 2.18 after this PR. And then only do the additional parse checks with latest versions.

I think it’s good to ensure all of (minimum versions, default versions, latest versions) work. That would be too much, though, so we have to pick and choose. I don’t have a strong opinion on what we should pick if we can only have one except that it seems best to be conservative about unnecessary changes in this PR since it’s already likely to be a matter of some controversy. My hope is that merge queues would allow us to cover at least both the minimum version and the default or latest, by punting all but one eval into the queue job; we could then also ensure hash stability between versions, which is important for Nixpkgs integrity and also I believe something that has regressed in the past (due to implementation bugs rather than Nixpkgs ones).

(Modulo available CI resources, checking eval against Lix seems like a sensible idea in general given a lot of contributors and deployments use it, even aside from how we encode the minimum version stuff.)
