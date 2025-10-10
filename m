From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove usages of obsolete pie hardening flag
Date: Fri, 10 Oct 2025 19:52:00 +0000
Message-ID: <449771.rc2421943325@nixpkgs.nixlore.dev>
In-Reply-To: <449771.patch.4a6e2ebd8a50@nixpkgs.nixlore.dev>
References: <449771@nixpkgs.nixlore.dev> <449771.patch.4a6e2ebd8a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449771#discussion_r2421943325
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -439,7 +438,7 @@ let
>          else
>            subtractLists hardeningDisable' (defaultHardeningFlags ++ hardeningEnable);
>        # hardeningDisable additionally supports "all".
> -      erroneousHardeningFlags = subtractLists knownHardeningFlags (
> +      erroneousHardeningFlags = subtractLists (knownHardeningFlags ++ [ "pie" ]) (

I have on my growing-and-not-shrinking notebook to micro-optimize the way these hardening flags are dealt with in `make-derivation`. They're a major source of memory pressure during Nix evaluation. I think if we removed all the `builtins.elem` calls in favor of building the right attrset or using containment checks or something like that, we could improve the metrics substantially.
