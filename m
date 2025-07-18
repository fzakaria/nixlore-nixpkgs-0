From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Fri, 18 Jul 2025 14:54:08 +0000
Message-ID: <426211.rc2216270853@nixpkgs.nixlore.dev>
In-Reply-To: <426211.patch.fbac9d2055ae@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev> <426211.patch.fbac9d2055ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#discussion_r2216270853
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -787,8 +784,9 @@ let
>                }";
>            errors = lib.concatMapStringsSep "\n" makeError overlappingNames;
>          in
> -        assert assertMsg envIsExportable
> -          "When using structured attributes, `env` must be an attribute set of environment variables.";
> +        assert assertMsg (
> +          isAttrs env && !isDerivation env
> +        ) "`env` must be an attribute set of environment variables.";

```suggestion
        ) "`env` must be an attribute set of environment variables. Set `env.env` or pick a more specific name.";
```
