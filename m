From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Tue, 02 Sep 2025 18:20:56 +0000
Message-ID: <439255.rc2316835190@nixpkgs.nixlore.dev>
In-Reply-To: <439255.rc2316732920@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev> <439255.rc2316732920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#discussion_r2316835190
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

I think we want a “default” test, basically: if a test that adds nothing at all rebuilds then it’s going to rebuild a lot of tests. Currently, `nixosTests.simple` takes *away* some things, so it’s not representative in that way.

It seems like the import was added in abdbdbebf613da18cb1b89e6c9b2216227046c0a in 2016 to reduce dependencies when changing systemd. OTOH, we certainly run tests that don’t use the minimal profile whenever we bump systemd.

I think I’ll defer the decision to @NixOS/systemd in lieu of a maintainer for the test. If people are using it for smoke‐testing NixOS after mass rebuilds, then we should probably pick or create a different test.
