From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: expose default `grammarsOverlay`
Date: Fri, 09 Oct 2026 10:31:40 +0000
Message-ID: <562257.rc4229161464@nixpkgs.nixlore.dev>
In-Reply-To: <562257.patch.9525b6da5873@nixpkgs.nixlore.dev>
References: <562257@nixpkgs.nixlore.dev> <562257.patch.9525b6da5873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562257#discussion_r4229161464
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -92,11 +89,10 @@ let
> [...]
> -            lockedVersionsOverlay
> -            grammarsOverlay
> -            grammarFixesOverlay
> -          ]
> +          lib.composeManyExtensions (
> +            [ lockedVersionsOverlay ]
> +            ++ (if isNull grammarsOverlay then [ defaultGrammarsOverlay ] else lib.toList grammarsOverlay)
> +          )

```suggestion
  lib.composeManyExtensions (
    [ lockedVersionsOverlay ]
    ++ lib.toList (lib.defaultTo defaultGrammarsOverlay grammarsOverlay)
  )
```

Sorry for not having realized this during the previous review round, I think it's more idiomatic.
