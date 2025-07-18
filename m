From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Fri, 18 Jul 2025 13:16:17 +0000
Message-ID: <426211.c3089456732@nixpkgs.nixlore.dev>
In-Reply-To: <426211@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#issuecomment-3089456732
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hydra does build packages with no `meta.platforms`. If the CI eval mismatches that it's a bug.
> 
> OK, I will look into that. In any case, this is an existing issue, not caused by this PR at all. I have seen this for quite a while already. I remember reading somewhere that hydra needs `meta.platforms` and thus concluded this to be the case. But apparently that's not true and these packages (without meta platform) are lost somewhere else along the way.

Scratch that:
- Packages without meta.platform seem to work the same way as others regarding Eval, according to my tests right now.
- The same kind of assertion error is also not caught by eval, when it's on a package that has meta platform listed (I tested `ronn`, which was changed in this PR, too).

What happens once an assertion fails: The package is removed from the listed attrpaths already. That's the first step of eval, calling `release-attrpaths-superset.nix`.

I will have to test more, but I think `assert` might in general not be caught by Eval.
