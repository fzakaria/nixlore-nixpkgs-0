From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: pURL implementation - fix checkMeta
Date: Tue, 21 Oct 2025 21:18:54 +0000
Message-ID: <453291.rc2449728021@nixpkgs.nixlore.dev>
In-Reply-To: <453291.rc2443231414@nixpkgs.nixlore.dev>
References: <453291@nixpkgs.nixlore.dev> <453291.rc2443231414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453291#discussion_r2449728021
X-GitHub-Login: h0nIg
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

Tristan and myself aligned, tryEval will not get included and we should fix the underlying problems instead: v2 https://github.com/NixOS/nixpkgs/pull/454333
