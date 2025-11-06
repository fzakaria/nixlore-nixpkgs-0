From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.extendMkDerivation: add argument excludeFunctionArgNames and improve argument documentation
Date: Thu, 06 Nov 2025 14:43:48 +0000
Message-ID: <459124.c3497585214@nixpkgs.nixlore.dev>
In-Reply-To: <459124@nixpkgs.nixlore.dev>
References: <459124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459124#issuecomment-3497585214
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel really queasy about backporting this change. Could you make a strong argument for changing/extending the function semantics two months before the branch goes quiescent?

I thought about adding the label myself (before I noticed it was already added).

My argument being that core build helpers should (usually) have a consistent interface across supported releases, so that packages that use them can backport changes relying on said interfaces if needed. This is a semantically trivial change, so I'm comfortable with it being backported.

However, on the flip side, future deprecations that use the new `excludeDrvArgNames` argument are unlikely to themselves be backported to a nearly-end-of-life release, so I guess we shouldn't need to backport this interface.
