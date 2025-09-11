From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reapply "stdenv: Add CPE fields to meta"
Date: Thu, 11 Sep 2025 11:33:22 +0000
Message-ID: <439074.rc2340331631@nixpkgs.nixlore.dev>
In-Reply-To: <439074.rc2329443247@nixpkgs.nixlore.dev>
References: <439074@nixpkgs.nixlore.dev> <439074.rc2329443247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439074#discussion_r2340331631
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -570,6 +575,24 @@ let
> [...]
> +    cpeParts:
> +    let
> +      values = attrValues cpeParts;
> +    in
> +    (length values == 11) && !any isNull values;
> +  makeCPE =
> +    cpeParts:
> +    "cpe:2.3:${cpeParts.part}:${cpeParts.vendor}:${cpeParts.product}:${cpeParts.version}:${cpeParts.update}:${cpeParts.edition}:${cpeParts.sw_edition}:${cpeParts.target_sw}:${cpeParts.target_hw}:${cpeParts.language}:${cpeParts.other}";

> Suggested change

That's just too many allocations and operations to add to each package evaluation.

> having makeCPE unpack the function arguments

That's a nice idea. Will do. Although I would still check the length to avoid using exceptions as flow control.
