From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, appimageTools: support finalAttrs
Date: Sun, 28 Jun 2026 09:44:38 +0000
Message-ID: <498806.rc3487675950@nixpkgs.nixlore.dev>
In-Reply-To: <498806.rc3487604780@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev> <498806.rc3487604780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806#discussion_r3487675950
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -11,342 +11,345 @@
> [...]
> +        optionalString
> +        splitString
> +        ;
>  
> -  # The splicing code does not handle `pkgsi686Linux` well, so we have to be
> -  # explicit about which package set it's coming from.
> -  inherit (pkgsHostTarget) pkgsi686Linux;
> +      inherit (lib.attrsets) removeAttrs;

Uuh... how? I looked at it a little bit but i'm pretty sure you can't just merge inherits that have different "source sets"
