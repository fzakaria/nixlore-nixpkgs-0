From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Thu, 04 Sep 2025 17:56:28 +0000
Message-ID: <439255.rc2322986682@nixpkgs.nixlore.dev>
In-Reply-To: <439255.rc2316732920@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev> <439255.rc2316732920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#discussion_r2322986682
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
> @@ -90,4 +94,9 @@ let
>    ];
>  
>  in
> -tweak (builtins.removeAttrs hydraJobs blacklist)
> +tweak (
> +  (builtins.removeAttrs nixpkgsJobs blacklist)
> +  // {
> +    nixosTests.simple = nixosJobs.tests.simple;

That's precisely the argument that I didn't understand earlier and don't understand, yet. Edit: Well, I kind of do understand the argument after writing this up :D. But I don't see where the commit message is off, yet.

So this label is an indicator for "all nixos tests will likely need to rebuild". Thus, we will have two kinds of false cases:
- false positive: `nixosTests.simple` changes, but *only* this test and not all other tests.
- false negative: `nixosTests.simple` stays the same, but in fact most other tests change.

By removing the `minimal` profile, we will increase the potential for false positives and decrease the false negatives.

The difference in the `minimal` profile seems to be basic NixOS configuration, but nothing about the NixOS test driver. I had understood the original issue mostly as "we'll want to batch changes to the *nixos test driver* with kernel updates". If that's the case, then we should keep the minimal profile - because removing the minimal profile will actually not make any difference to catching test driver changes.

Now, if the scope is "catching cases where most NixOS tests rebuild, independently whether caused by basic NixOS config changes or test driver", then we should remove the minimal profile, because we should keep the test as "default" as possible.

Keeping the test as default as possible is what I mean by "as little moving parts as possible" in the commit message. Once we add more to the test, we increase chances of missing a change to any of the default behavior for a test, thus increasing false negatives - which it seems the goal was to avoid.

Could you help me with the commit message / what exactly is off in it? I don't see it (although I think I do understand the problem space better now, after writing this up...)
