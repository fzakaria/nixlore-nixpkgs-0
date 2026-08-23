From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] koboldcpp: refactor, 1.119 -> 1.124
Date: Sun, 23 Aug 2026 18:27:11 +0000
Message-ID: <537338.rc3839256854@nixpkgs.nixlore.dev>
In-Reply-To: <537338.patch.c35a372aa83b@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev> <537338.patch.c35a372aa83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338#discussion_r3839256854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -72,46 +100,69 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> +  # separately rebuilt CPU-only fallback. Reusing the Metal object files for
> +  # the fallback would leave --failsafe dependent on Metal too.
> +  postBuild = lib.optionalString metalSupport ''
> +    mkdir metal-libraries
> +    mv koboldcpp_default.so metal-libraries/
> +    if test -f koboldcpp_noavx2.so; then
> +      mv koboldcpp_noavx2.so metal-libraries/
> +    fi

Can't we use a nix condition here, too?
