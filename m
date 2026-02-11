From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: modernize
Date: Wed, 11 Feb 2026 17:04:27 +0000
Message-ID: <489429.rc2794449311@nixpkgs.nixlore.dev>
In-Reply-To: <489429.rc2793731296@nixpkgs.nixlore.dev>
References: <489429@nixpkgs.nixlore.dev> <489429.rc2793731296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489429#discussion_r2794449311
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

You should inspect the failure either way. It's still a thing that's failing… I feel like that malicious actor scenario is also *really* contrived.

If `testers.testVersion` is no longer wanted, then please remove that first. And turn it into an error, or a no-op that prints a warning. Or put language into the corresponding places that explicitly says it should no longer be used before all of this. Not "you can, but we recommend <x> instead".

Right now, this just seems like "my preference" vs "your preference". And I'm the maintainer of this package. And I'd like to stick to my not-forbidden preference, please.
