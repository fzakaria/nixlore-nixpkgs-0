From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Sun, 26 Apr 2026 07:00:33 +0000
Message-ID: <506700.rc3143119441@nixpkgs.nixlore.dev>
In-Reply-To: <506700.rc3111831146@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.rc3111831146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3143119441
X-GitHub-Login: ShamrockLee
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

> Ah, I see what you mean. Yes, at the moment I am hiding `withDocs` to avoid a rebuild of the default schemes.

I see. Sounds sensible.

> OTOH it's another thing I'd postpone to the `extendMkDerivation` refactor, as I guess we prefer having `withDocs` in `passthru` while allowing`.overrideAttrs { withDocs = true; }`

Is it because `withDocs` used to be in `passthru` but now we want to pass it directly?
It is implementable, but would be tricky to maintain. I found it more straightforward to choose a way to pass the argument (directly or `passthru`) and stick to it.
