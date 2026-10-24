From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reproto: init at 0.3.6
Date: Sat, 24 Oct 2026 16:23:59 +0000
Message-ID: <572923.rc4367719655@nixpkgs.nixlore.dev>
In-Reply-To: <572923.rc4364566304@nixpkgs.nixlore.dev>
References: <572923@nixpkgs.nixlore.dev> <572923.rc4364566304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572923#discussion_r4367719655
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reproto/package.nix b/pkgs/by-name/re/reproto/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    pytest-xdist
> +    pytestCheckHook
> +    tree-sitter-language-pack
> +  ]);
> +
> +  postInstall = ''
> +    installShellCompletion --cmd reproto --bash src/reproto/completions.sh
> +  ''

reproto now prints its own completion scripts for bash, zsh and fish (`_REPROTO_COMPLETE=<shell>_source reproto`), so the recipe installs all three with the same `installShellCompletion` form as prototext, protoscan and protolens. bash already had reproto's own script; zsh and fish get new ones, built on Click's, since Click's stock scripts drop the descriptor files reproto completes after `-I`. Released in 0.3.6.
