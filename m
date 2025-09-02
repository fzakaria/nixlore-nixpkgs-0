From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Tue, 02 Sep 2025 18:57:01 +0000
Message-ID: <439255.rc2316907564@nixpkgs.nixlore.dev>
In-Reply-To: <439255.rc2316732920@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev> <439255.rc2316732920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#discussion_r2316907564
X-GitHub-Login: GrimmTheShrimp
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

I would +1 a real "neutral" test, whether that is `simple` actually made simple or something else. Something that does basically just `machine.succeed("echo 'hello world'")`.

The `simple` test is certainly not sufficient to smoke-test systemd. It is decent enough for smoke-testing qemu itself, but for that any test would work. I personally don't see a real need for a minimal test, but if anyone would *want* a minimal test, we can move the current `simple` test to be named `minimal` (or similar, indicating its intended to be small) and create a new (more neutral) `simple` test.

We have `nixosTests.systemd` as a systemd smoke test. There is some more things going on there, but it should be run on any change to systemd anyways, rebuilds be damned. I at least wouldn't feel confident opening/merging any PR without running that.
