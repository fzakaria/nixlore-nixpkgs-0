From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 07 Oct 2025 22:39:49 +0000
Message-ID: <432957.rc2412091684@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2410599625@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2410599625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2412091684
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

BTW, we could ping people in PR #280592 for inputs about the design decision of `writeTextFile`'s `derivationArgs`.

@9999years, what do you think about the `passthru` and `meta` priority when introducing `derivationArgs`?
