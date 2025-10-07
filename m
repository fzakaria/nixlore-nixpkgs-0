From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 07 Oct 2025 15:00:26 +0000
Message-ID: <432957.rc2410952207@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2410599625@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2410599625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2410952207
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -13,114 +13,157 @@ let
> [...]
> +        meta ? null,
> +      }@args:
> +      let
> +        compatArgs = getOptionalAttrs [
> +          "nativeBuildInputs"
> +          "buildInputs"
> +          "meta"
> +        ] args;

I hope to eventually place all of them into `derivationArgs`, so I choose to let the `derivtaionArgs`-specified meta win.

Current implementation of `writeTextFile` merges the two but prioritize sub-attributes from `derivationArgs`. Maybe we could adopt it.
