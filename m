From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openshadinglanguage: unpin llvm, cleanup, adopt
Date: Tue, 28 Apr 2026 23:37:06 +0000
Message-ID: <514285.rc3157832771@nixpkgs.nixlore.dev>
In-Reply-To: <514285.patch.2f1ec9fe15f3@nixpkgs.nixlore.dev>
References: <514285@nixpkgs.nixlore.dev> <514285.patch.2f1ec9fe15f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514285#discussion_r3157832771
X-GitHub-Login: SuperSandro2000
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

nit: if we remove those 3 flags later, we could first remove them and then only migrate the others.
