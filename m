From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 31 Oct 2025 13:00:41 +0000
Message-ID: <437723.c3472997390@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3472997390
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Collecting everything that was reported as a breaking change or negative impact:
- https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2479885892
- https://github.com/NixOS/nixpkgs/issues/456994
- https://github.com/NixOS/nixpkgs/issues/457218

This is a *huge* PR: 99 commits, 226 files changed, 9k lines changed.

It was merged without approvals, while review was still on going. It was merged 10 days after the feature freeze.

The main addition is CUDA 13, but the description mentions:

> The addition of CUDA 13 does not mean packages will suddenly work with CUDA 13. Expect breakages.

That means that CUDA 13 will possibly stay unusable on the stable release? I guess the CUDA 13 part is not required at this time.

Everything else looks mostly like refactoring. I assume the biggest problem down the road will be, that this massive changeset will make backports near impossible, if this thing is only merged after branch-off?

This was not given as a reason, though, the reason for merge was:

> we need to get this in so we can iterate on it

Frankly, merging this massive thing at once is not iterating. Splitting this up, especially the changes to non-cuda packages (by-name etc.), looking at the impact for much smaller parts of this is the right way to do it, I think.

---

Unfortunately, due to the sheer size and me being entirely unfamiliar with all the CUDA packaging, I can't judge whether it's reasonable to fix this quickly.

The sensible option from my perspective is to revert *now* and reapply after branch-off. The longer we wait with the revert, the more likely we are going to have to deal with conflicts on the revert itself.
