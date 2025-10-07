From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 07 Oct 2025 13:15:12 +0000
Message-ID: <432957.rc2410599625@nixpkgs.nixlore.dev>
In-Reply-To: <432957.patch.1b0981b3cbf6@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.patch.1b0981b3cbf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2410599625
X-GitHub-Login: philiptaron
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

The overriding here is a bit odd. Let's look at `meta` but this applies to any of them.

If `meta` is in both the `args` and `derivationArgs`, whatever is in `derivationArgs` wins. That's the opposite of what I would have expected.

There's three choices:

1. Enforce no overlap between the two. Subchoice: error or warning?
2. Have one of them win. Subchoice: is it the one in `args` or `derivationArgs`?
3. Merge them. Subchoice: in what order?
