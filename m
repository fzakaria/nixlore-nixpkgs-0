From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openshadinglanguage: unpin llvm, cleanup, adopt
Date: Wed, 29 Apr 2026 02:28:35 +0000
Message-ID: <514285.rc3158278589@nixpkgs.nixlore.dev>
In-Reply-To: <514285.rc3157832771@nixpkgs.nixlore.dev>
References: <514285@nixpkgs.nixlore.dev> <514285.rc3157832771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514285#discussion_r3158278589
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openshadinglanguage/package.nix b/pkgs/by-name/op/openshadinglanguage/package.nix
> @@ -34,15 +34,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    cmakeFlags = [
> -    "-DBoost_ROOT=${boost}"
> -    "-DUSE_BOOST_WAVE=ON"
> -    "-DENABLE_RTTI=ON"
> +    (lib.cmakeBool "ENABLE_RTTI" true)
> +    (lib.cmakeBool "USE_BOOST_WAVE" true)
> +    (lib.cmakeFeature "Boost_ROOT" "${boost}")

Sure, though IMO not worth going through the rebase conflicts. It’s easier to work with the changes that way, because then iteration on the vars doesn’t fight the less-likely-to-change-refactor.
