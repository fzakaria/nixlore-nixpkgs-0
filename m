From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Sun, 26 Apr 2026 12:14:18 +0000
Message-ID: <506700.rc3143455927@nixpkgs.nixlore.dev>
In-Reply-To: <506700.rc3111831146@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.rc3111831146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3143455927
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

> Is it because `withDocs` used to be in `passthru` but now we want to pass it directly?

Why `passthru`? Why indeed. I thought I had more reasons, but for the TeX Live environments, it is only to avoid a rebuild. But we have to rebuild anyway to satisfy nixpkgs-vet. At any rate, I actually like the more self-documenting quality of having `withDocs` as part of the attributes, and `withDocs` *does* change the derivation in meaningful ways, so I switched to your recommendation.
