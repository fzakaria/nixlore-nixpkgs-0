From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Tue, 02 Sep 2025 17:28:54 +0000
Message-ID: <439255.rc2316732920@nixpkgs.nixlore.dev>
In-Reply-To: <439255.patch.e3f583c5bf44@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev> <439255.patch.e3f583c5bf44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#discussion_r2316732920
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

If we use `simple` as the exemplar for this, can we drop the minimal profile from it? The majority of tests do not use it, and I think that we should catch changes to things that would rebuild all tests not using the minimal profile.

OTOH, this would cause the `simple` test to involve more builds itself, which might go against using it as a NixOS smoke test for mass rebuilds? Maybe we could split it out into two tests or something, but that sounds kind of annoying.
