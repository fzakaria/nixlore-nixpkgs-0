From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] lib.types.mkOptionType: add support for extensibility
Date: Sat, 25 Oct 2025 07:40:44 +0000
Message-ID: <447536.rc2462645121@nixpkgs.nixlore.dev>
In-Reply-To: <447536.patch.ccd2cdc1292d@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev> <447536.patch.ccd2cdc1292d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536#discussion_r2462645121
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -160,118 +163,178 @@ let
> [...]
> +                  lib.extends f prev self'
> +                  // {
> +                    __constructor__ =
> +                      let
> +                        applyExtendRecursively =
> +                          value: if isFunction value then arg: applyExtendRecursively (value arg) else value.extend f;
> +                      in
> +                      applyExtendRecursively self.__constructor__;

```suggestion
                    __constructor__ =
                      if isFunction self.__constructor__ then
                        let
                          applyExtendRecursively =
                            value: if isFunction value then arg: applyExtendRecursively (value arg) else value.extend f;
                        in
                        applyExtendRecursively self.__constructor__
                      else
                        self';

```
