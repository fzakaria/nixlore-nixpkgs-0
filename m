From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-git-sh: add support for fish
Date: Thu, 04 Sep 2025 19:30:12 +0000
Message-ID: <439958.rc2323273313@nixpkgs.nixlore.dev>
In-Reply-To: <439958.rc2323039233@nixpkgs.nixlore.dev>
References: <439958@nixpkgs.nixlore.dev> <439958.rc2323039233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439958#discussion_r2323273313
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf-git-sh/package.nix b/pkgs/by-name/fz/fzf-git-sh/package.nix
> @@ -50,17 +52,30 @@ stdenv.mkDerivation rec {
> [...]
>      install -D fzf-git.sh $out/share/${pname}/fzf-git.sh
> +    install -D fzf-git.fish $out/share/${pname}/fzf-git.fish
> +  '';
> +
> +  # Smoke test
> +  installCheckPhase = ''
> +    export HOME=$(mktemp -d)
> +    bash -c "source $out/share/${pname}/fzf-git.sh"

I was considering it for the symmetry, but since we are already in a bash shell it seemed a bit excessive. Prefer to add it or use `$SHELL` maybe?
