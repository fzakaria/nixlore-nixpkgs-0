From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Sat, 25 Apr 2026 15:16:31 +0000
Message-ID: <506700.rc3142153626@nixpkgs.nixlore.dev>
In-Reply-To: <506700.rc3111831146@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.rc3111831146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3142153626
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
> @@ -41,448 +35,489 @@ lib.fix (
> [...]
> -  }@args:
> +  }:
> +  buildEnv (
> +    finalAttrs:
> +
> +    let
> +      withDocs = finalAttrs.withDocs or false;
> +      withSources = finalAttrs.withSources or false;

> are you intentionally hiding the `withDoc` and `withSources` from the default `drvAttrs` while preserving

Ah, I see what you mean. Yes, at the moment I am hiding `withDocs` to avoid a rebuild of the default schemes.

I suppose the package does become clearer if `withDocs` is present and set to false, so one can guess it can be overridden without reading the manual. OTOH it's another thing I'd postpone to the `extendMkDerivation` refactor, as I guess we prefer having `withDocs` in `passthru` while allowing`.overrideAttrs { withDocs = true; }` (I haven't looked yet into `extendMkDerivation` so maybe this doesn't make sense).
