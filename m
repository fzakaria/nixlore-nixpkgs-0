From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] bats.libraries: run tests, update bats-detik
Date: Fri, 18 Sep 2026 20:34:35 +0000
Message-ID: <564706.rc4050494487@nixpkgs.nixlore.dev>
In-Reply-To: <564706.patch.7ae571586284@nixpkgs.nixlore.dev>
References: <564706@nixpkgs.nixlore.dev> <564706.patch.7ae571586284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564706#discussion_r4050494487
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bats/package.nix b/pkgs/by-name/ba/bats/package.nix
> @@ -156,50 +160,78 @@ resholve.mkDerivation (finalAttrs: {
>        meta = removeAttrs finalAttrs.meta [ "position" ];
>      };
>  
> -  passthru.tests = {
> +  passthru.tests = let
> +    testBatsLibrary = name: library: stdenv.mkDerivation {

The main reason I'm testing these here instead of putting a passthru test on each individual library (or even trying to run from checkPhase in each library itself) is that at least a couple of these also use bats-support in their own test suites. 

I can think of other approaches, but I didn't love any of them.

Edit: I guess I should be clearer on the separation issue I mentioned in the testPatch comment. Regardless of where the individual tests live I think it's a good idea for them to referenced in `bats.tests` to make it easy to co-validate updates to bats and libraries. I'm just not liking having implementation details of these tests spread across both files.
