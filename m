From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reapply "stdenv: Add CPE fields to meta"
Date: Mon, 08 Sep 2025 07:58:52 +0000
Message-ID: <439074.rc2329449119@nixpkgs.nixlore.dev>
In-Reply-To: <439074.rc2329443247@nixpkgs.nixlore.dev>
References: <439074@nixpkgs.nixlore.dev> <439074.rc2329443247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439074#discussion_r2329449119
X-GitHub-Login: ConnorBaker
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

Instead of doing the length check above, have you considered having `makeCPE` unpack the function arguments? That would ensure that both the length is correct and that the names are correct.
