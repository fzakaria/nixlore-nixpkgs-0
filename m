From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: withEmacsPlus, patches for darwin
Date: Wed, 04 Feb 2026 08:35:54 +0000
Message-ID: <481563.rc2762817936@nixpkgs.nixlore.dev>
In-Reply-To: <481563.patch.cad46f4fa366@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev> <481563.patch.cad46f4fa366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563#discussion_r2762817936
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -66,46 +95,62 @@ let
> [...]
> +            '';
> +            "plus" = ''
> +
> +              This is stock upstream Emacs, plus the patches from the
> +              homebrew-emacs-plus project.  It offers a wide range of extra
> +              functionality over regular Emacs package. Emacs+ intent is to give
> +              the most of ‘plus’ stuff by default, leaving only controversial
> +              options as opt-in.

re `opt-in`:

We do not support opt-in emacs-plus features/patches.  Nor do I think we should support them because users who want them can get them using the standard `.overrideAttrs (old: { patches = old.patches or [ ] ++ [ ... ]; })`.

So maybe do not mention `opt-in` features?
