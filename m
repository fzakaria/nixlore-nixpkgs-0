From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/customisation: add overrideVariant to preserve API in by-name migrations, fix formatting in docstring
Date: Wed, 01 Jul 2026 22:18:47 +0000
Message-ID: <537454.rc3509350368@nixpkgs.nixlore.dev>
In-Reply-To: <537454.rc3509286287@nixpkgs.nixlore.dev>
References: <537454@nixpkgs.nixlore.dev> <537454.rc3509286287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537454#discussion_r3509350368
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -877,7 +917,7 @@ rec {
>          # Inherit the __functionArgs from the base build helper
>          optionalAttrs inheritFunctionArgs (removeAttrs (functionArgs constructDrv) excludeDrvArgNames)
>          # Recover the __functionArgs from the derived build helper
> -        // functionArgs (extendDrvArgs { })
> +        # // functionArgs (extendDrvArgs { })

Accidental! My AI assistant slipped a comment token in there while formatting the file, and I didn't catch it before pushing. I am reverting it now so we don't break callPackage reflection for custom builder arguments.
