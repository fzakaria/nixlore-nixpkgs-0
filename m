From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: switch to nodejs-slim
Date: Fri, 05 Jun 2026 18:35:28 +0000
Message-ID: <514575.rc3364646632@nixpkgs.nixlore.dev>
In-Reply-To: <514575.patch.36b6c90e6b2a@nixpkgs.nixlore.dev>
References: <514575@nixpkgs.nixlore.dev> <514575.patch.36b6c90e6b2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514575#discussion_r3364646632
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
> @@ -109,7 +114,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>                ];
>              })
>            );
> -      inherit nodejs majorVersion;
> +      nodejs-slim = nodejs-slim';
> +      #FIXME: remove this in a future version.
> +      nodejs = lib.warn "Use pnpm.nodejs-slim instead of pnpm.nodejs" nodejs-slim';

```suggestion
      nodejs = lib.warn "pnpm.nodejs: Use pnpm.nodejs-slim instead of pnpm.nodejs" nodejs-slim';
```
