From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Fri, 07 Nov 2025 20:27:21 +0000
Message-ID: <459543.rc2505374377@nixpkgs.nixlore.dev>
In-Reply-To: <459543.rc2505301041@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.rc2505301041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2505374377
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -659,6 +663,9 @@ let
>        # or nix-env complains: https://github.com/NixOS/nix/blob/2.18.8/src/nix-env/nix-env.cc#L963
>        ${if maintainersPosition == null then null else "maintainersPosition"} = maintainersPosition;
>        ${if teamsPosition == null then null else "teamsPosition"} = teamsPosition;
> +
> +      # Default to an application since most packages are applications
> +      type = [ packageTypes.application ];

I understand the good intention, but disagree with the conclusion.

If the type is important, it must be set declaratively by the derivation, or else whichever default is picked here instantly becomes suspicious: *“is this one entry in my SBOM really an application, or is it something else?”*

The default categorization needs to be clearly labeled so, so that the tooling that consumes the data can have confidence in the chosen semantics.

That's not opinion, that's fact.

If everything defaults to `application`, then `application` becomes `unknown` in practice. At least that's my experience currently with dealing with SBOM tooling.
