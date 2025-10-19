From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: pURL implementation - fix checkMeta
Date: Sun, 19 Oct 2025 10:00:50 +0000
Message-ID: <453291.rc2443231414@nixpkgs.nixlore.dev>
In-Reply-To: <453291.patch.7f814e1a4436@nixpkgs.nixlore.dev>
References: <453291@nixpkgs.nixlore.dev> <453291.patch.7f814e1a4436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453291#discussion_r2443231414
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -733,6 +736,12 @@ let
>                # 2) locally set through API
>                if purlPartsFormatted != null then
>                  [ purlPartsFormatted ]
> +              else if
> +                !evaluateSrc
> +                || !(builtins.tryEval attrs.src or [ ]).success
> +                || !(builtins.tryEval attrs.srcs or [ ]).success

That's precisely the stuff I am not happy about, because we can't make a meaningful difference between asserts/throws that are "good to ignore" and those that actually are a problem. We use both across the tree.
