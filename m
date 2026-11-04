From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: further performance cleanups
Date: Wed, 04 Nov 2026 15:33:45 +0000
Message-ID: <583020.rc4469597773@nixpkgs.nixlore.dev>
In-Reply-To: <583020.patch.40440ef72d40@nixpkgs.nixlore.dev>
References: <583020@nixpkgs.nixlore.dev> <583020.patch.40440ef72d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583020#discussion_r4469597773
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -856,10 +845,19 @@ let
> [...]
> -              inherit config;
> +              config =
> +                if isAttrs config then
> +                  config
> +                else
> +                  throw (
> +                    messages.non_attrs_config {
> +                      inherit config prefix;

I think you're dropping a path here.

```suggestion
                      inherit config;
                      prefix = prefix ++ [ n ];
```
