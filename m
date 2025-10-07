From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 07 Oct 2025 15:39:10 +0000
Message-ID: <432957.rc2411073455@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2410599625@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2410599625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2411073455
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

I wonder for both passthru and meta whether they ought to get the `pname` treatment, then. Like `pname` and `version` and `name`, they _do_ feel like they belong on this level rather than in derivation args, and they _don't_ feel like they ought to influence the derivation (unlike, obviously, `buildInputs, `nativeBuildInputs`, and `postBuild`.)
