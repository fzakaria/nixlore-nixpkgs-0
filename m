From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add warning for `x86_64-darwin` deprecation
Date: Thu, 19 Feb 2026 20:48:30 +0000
Message-ID: <492100.rc2830091463@nixpkgs.nixlore.dev>
In-Reply-To: <492100.r3828427041@nixpkgs.nixlore.dev>
References: <492100@nixpkgs.nixlore.dev> <492100.r3828427041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492100#discussion_r2830091463
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
> @@ -101,6 +106,6 @@ in
>  tweak (
>    (removeAttrs nixpkgsJobs blacklist)
>    // {
> -    nixosTests.simple = nixosJobs.tests.simple;
> +    nixosTests = lib.filterAttrs (name: _: name == "simple") nixosJobs.tests;

Intuitively, it feels like there must be a simpler way to express "take the `simple` attribute if it exists".

Regardless, this should be safe to backport.
