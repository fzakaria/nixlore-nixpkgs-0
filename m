From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: avoid throwing for invalid platforms combinations in CI
Date: Sat, 19 Jul 2025 13:44:47 +0000
Message-ID: <426645.c3092359409@nixpkgs.nixlore.dev>
In-Reply-To: <426645@nixpkgs.nixlore.dev>
References: <426645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426645#issuecomment-3092359409
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We've long had an accepted PR that seems a better solution all around, https://github.com/NixOS/rfcs/blob/master/rfcs/0127-issues-warnings.md
> 
> Perhaps this is a good motivator to finally implement it?

While I agree that `meta.problems` would be a better way to implement the *throwing* that these packages do - I don't think we should block fixing correctness issues for CI on it.

Let's put it that way: There is currently no infrastructure to report these problems. Using `throw` like these packages did before is problematic for CI, because it means that CI can not report errors on failed asserts/throws. The "hack" is currently already in using `throw` here, but everyone got away with it, because CI didn't properly check...
