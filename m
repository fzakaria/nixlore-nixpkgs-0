From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Fri, 07 Nov 2025 20:07:38 +0000
Message-ID: <459543.rc2505301041@nixpkgs.nixlore.dev>
In-Reply-To: <459543.patch.28a6d6b9b9fd@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.patch.28a6d6b9b9fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2505301041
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

Thinking more about it, I don't think this should default to anything.

This should instead leave it to the consuming software to decide what to do with `null` (or otherwise) entries.

I actually doubt that most packages are applications.

Think about the implications of the following attribute path: `pkgs.hello.src.meta`
