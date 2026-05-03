From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib/customization: various performance improvements
Date: Sun, 03 May 2026 12:07:32 +0000
Message-ID: <515116.rc3178084999@nixpkgs.nixlore.dev>
In-Reply-To: <515116.patch.0b29c3289ede@nixpkgs.nixlore.dev>
References: <515116@nixpkgs.nixlore.dev> <515116.patch.0b29c3289ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515116#discussion_r3178084999
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -159,28 +159,28 @@ rec {
> [...]
> +            f
> +            // fDecorated
> +            # Decorate f.override if presented
> +            // lib.optionalAttrs (f ? override) {
> +              override = fdrv: makeOverridable (f.override fdrv);
> +            }
> +          )
> +            (mirrorArgs f')

Why not inline this further?
