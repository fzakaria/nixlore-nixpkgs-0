From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openroad: 26Q2 -> 26Q3
Date: Thu, 13 Aug 2026 22:51:08 +0000
Message-ID: <551828.rc3779691900@nixpkgs.nixlore.dev>
In-Reply-To: <551828.patch.770d66252b98@nixpkgs.nixlore.dev>
References: <551828@nixpkgs.nixlore.dev> <551828.patch.770d66252b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551828#discussion_r3779691900
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
> @@ -104,32 +105,37 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    })
> +    # Note: the from_chars feature-test patch (OpenSTA commit a5921d1ca) and
> +    # the sprintf -> snprintf Logger::error patch (OpenROAD PR #10127) that
> +    # used to live here are both already resolved upstream as of 26Q3: the
> +    # from_chars feature-test guard is already present in the vendored
> +    # OpenSTA source (patch fails as "already applied"), and error() was
> +    # independently rewritten to use fmt::format instead of a raw sprintf
> +    # buffer (patch fails on changed context) -- both dropped.

This is useless.
