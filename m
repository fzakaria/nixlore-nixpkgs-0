From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: expose default `grammarsOverlay`
Date: Fri, 09 Oct 2026 10:43:09 +0000
Message-ID: <562257.rc4229249363@nixpkgs.nixlore.dev>
In-Reply-To: <562257.patch.b536fb6da8b6@nixpkgs.nixlore.dev>
References: <562257@nixpkgs.nixlore.dev> <562257.patch.b536fb6da8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562257#discussion_r4229249363
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
> @@ -78,7 +78,15 @@ in
> [...]
> +    (
> +      final: prev:
> +      lib.attrsets.filterAttrs (k: _: k == "tree-sitter-haskell" || k == "tree-sitter-perl") (
> +        helix.defaultGrammarsOverlay final prev
> +      )
> +    )
> +    grammarsOverlay
> +  ];

Why not re-using the entire overlay from `helix` by the way?
