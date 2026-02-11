From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: modernize
Date: Wed, 11 Feb 2026 15:15:18 +0000
Message-ID: <489429.rc2793858269@nixpkgs.nixlore.dev>
In-Reply-To: <489429.rc2793731296@nixpkgs.nixlore.dev>
References: <489429@nixpkgs.nixlore.dev> <489429.rc2793731296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489429#discussion_r2793858269
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
> @@ -97,16 +98,18 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook

https://github.com/NixOS/nixpkgs/blob/a97b4614bc1fd0828e7be63d4639e2dc55c2ba86/doc/stdenv/passthru.chapter.md?plain=1#L86-L90

This mentions that using either is possible, and that `versionCheckHook` is recommended because of these "advantages":

> - If the `versionCheckPhase` (the phase defined by [`versionCheckHook`](#versioncheckhook)) fails, it triggers a failure which can't be ignored if you use the package, or if you find out about it in a [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review) report.

This just makes overriding more annoying I think. It being in `.passthru.tests` would still cause a commit-title-based OfBorg run to fail, which is where that kind of failure makes sense, without getting in the way of overriding. And if you do want to verify the version while overriding, then the test still exists.

> - Sometimes packages become silently broken - meaning they fail to launch but their build passes because they don't perform any tests in the `checkPhase`. If you use this tool infrequently, such a silent breakage may rot in your system / profile configuration, and you will not notice the failure until you will want to use this package. Testing such basic functionality ensures you have to deal with the failure when you update your system / profile.

The current `installCheckPhase` already tests the functionality of the produced binaries more thoroughly than the version check.

> - When you open a PR, [ofborg](https://github.com/NixOS/ofborg)'s CI _will_ run `passthru.tests` of [packages that are directly changed by your PR (according to your commits' messages)](https://github.com/NixOS/ofborg?tab=readme-ov-file#automatic-building), but if you'd want to use the [`@ofborg build`](https://github.com/NixOS/ofborg?tab=readme-ov-file#build) command for dependent packages, you won't have to specify in addition the `.tests` attribute of the packages you want to build, and nobody will be able to avoid these tests.

Manual OfBorg invocations not auto-including `.passthru.tests` is fine I think. It builds what you tell it to build. I might be more frustrated if it always auto-included `.passthru.tests` of specified packages, even if you didn't want to waste OfBorg's time with them.

I'd rather have our processes adapted to not ignore `.passthru.tests`, via smth like https://github.com/Mic92/nixpkgs-review/issues/77 …
