From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add warning for `x86_64-darwin` deprecation
Date: Sun, 22 Feb 2026 19:05:50 +0000
Message-ID: <492100.rc2838385557@nixpkgs.nixlore.dev>
In-Reply-To: <492100.rc2830091463@nixpkgs.nixlore.dev>
References: <492100@nixpkgs.nixlore.dev> <492100.rc2830091463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492100#discussion_r2838385557
X-GitHub-Login: emilazy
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

I always expect `lib.getAttrs` to do this, and indeed mistakenly pushed out a version with that at first. Unfortunately it doesn’t. If there is a simpler way, I don’t know it, sadly.
