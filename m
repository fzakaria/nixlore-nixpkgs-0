From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reapply "stdenv: Add CPE fields to meta"
Date: Thu, 11 Sep 2025 11:33:54 +0000
Message-ID: <439074.rc2340334227@nixpkgs.nixlore.dev>
In-Reply-To: <439074.rc2329428188@nixpkgs.nixlore.dev>
References: <439074@nixpkgs.nixlore.dev> <439074.rc2329428188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439074#discussion_r2340334227
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -634,6 +657,56 @@ let
> [...]
> +                  result = f attrs.meta.identifiers.cpeParts.vendor attrs.version;
> +                  # Note that attrs.meta.identifiers.cpeParts at this point can include defaults with user overrides.
> +                  # Since we can't split them apart, user overrides don't apply to possibleCPEs.
> +                  guessedParts = cpeParts // result.value;
> +                in
> +                optional (result.success && (hasAllCPEParts guessedParts)) {
> +                  cpeParts = guessedParts;
> +                  cpe = (makeCPE guessedParts);

Applied
