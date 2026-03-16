From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters: add `overrideMkDerivationArgs`
Date: Mon, 16 Mar 2026 09:28:08 +0000
Message-ID: <496862.rc2939130469@nixpkgs.nixlore.dev>
In-Reply-To: <496862.rc2932072978@nixpkgs.nixlore.dev>
References: <496862@nixpkgs.nixlore.dev> <496862.rc2932072978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496862#discussion_r2939130469
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -215,6 +215,23 @@ rec {
> [...]
> +    Modify a stdenv so as to extend `mkDerivation`'s arguments.
> +    A stronger version of `addAttrsToDerivation`.
> +
> +    Example:
> +      requestCcache =
> +        overrideMkDerivationArgs
> +           (oldAttrs: {
> +             requiredSysteFeatures = oldAttrs.requiredSysteFeatures or [ ] ++ [ "ccache" ];

Thank you for catching this! I've updated the commit accordingly!
