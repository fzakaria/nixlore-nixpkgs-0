From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protolens: init at 0.3.4
Date: Wed, 14 Oct 2026 16:02:47 +0000
Message-ID: <572911.rc4273202364@nixpkgs.nixlore.dev>
In-Reply-To: <572911.rc4268485050@nixpkgs.nixlore.dev>
References: <572911@nixpkgs.nixlore.dev> <572911.rc4268485050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572911#discussion_r4273202364
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protolens/package.nix b/pkgs/by-name/pr/protolens/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  # buf's language server gives the editor go-to-definition, references and
> +  # hover; without it the file opens, highlighted, without navigation.
> +  withBuf ? false,
> +}:
> +
> +let
> +  # What the editor key needs on the wrapper's PATH: nothing by default.
> +  editorPath = lib.optional withNeovim neovim ++ lib.optional withBuf buf;

Yes, all four combinations are valid, and the two options are independent.

- neither: the user's own `nvim`, without navigation (a one-time notice says buf is missing);
- `withNeovim`: a packaged `nvim`, without navigation;
- `withBuf`: the user's own `nvim`, with go-to-definition and the rest;
- both: fully self-contained.
