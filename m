From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Thu, 04 Sep 2025 18:00:11 +0000
Message-ID: <439255.rc2322998982@nixpkgs.nixlore.dev>
In-Reply-To: <439255.rc2316732920@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev> <439255.rc2316732920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#discussion_r2322998982
X-GitHub-Login: emilazy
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

> Now, if the scope is "catching cases where most NixOS tests rebuild, independently whether caused by basic NixOS config changes or test driver", then we should remove the minimal profile, because we should keep the test as "default" as possible.

Right. I think this is indeed what we want to catch, because it’s the end result on Hydra that matters, not what component they happen to touch. (Any given kernel version won’t rebuild *every* test, either, because some of them use other kernels.)

I guess re‐reading the commit message there’s nothing in it I think is incorrect; I just got the impression that the reason to desire it hadn’t been fully communicated :)
