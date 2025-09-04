From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-git-sh: add support for fish
Date: Thu, 04 Sep 2025 18:16:39 +0000
Message-ID: <439958.rc2323061164@nixpkgs.nixlore.dev>
In-Reply-To: <439958.rc2323041779@nixpkgs.nixlore.dev>
References: <439958@nixpkgs.nixlore.dev> <439958.rc2323041779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439958#discussion_r2323061164
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf-git-sh/package.nix b/pkgs/by-name/fz/fzf-git-sh/package.nix
> @@ -50,17 +52,30 @@ stdenv.mkDerivation rec {
> [...]
> +    install -D fzf-git.fish $out/share/${pname}/fzf-git.fish
> +  '';
> +
> +  # Smoke test
> +  installCheckPhase = ''
> +    export HOME=$(mktemp -d)
> +    bash -c "source $out/share/${pname}/fzf-git.sh"
> +    ${lib.getExe fish} -c "source $out/share/${pname}/fzf-git.fish"

Do we do anything like this anywhere else? I'm not necessarily opposed to it, but I'm not sure how much value it gives us, and existing users might not be too pleased at having fish pulled in as an extra dependency.

I spotted one place that there's somewhere similar, but it doesn't seem to be a common pattern in the tree.
