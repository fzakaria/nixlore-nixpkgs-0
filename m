From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters: add `overrideMkDerivationArgs`
Date: Fri, 13 Mar 2026 15:42:25 +0000
Message-ID: <496862.rc2932072978@nixpkgs.nixlore.dev>
In-Reply-To: <496862.patch.3c4cf6301aef@nixpkgs.nixlore.dev>
References: <496862@nixpkgs.nixlore.dev> <496862.patch.3c4cf6301aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496862#discussion_r2932072978
X-GitHub-Login: RossComputerGuy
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

```suggestion
             requiredSystemFeatures = oldAttrs.requiredSystemFeatures or [ ] ++ [ "ccache" ];
```

Typo
