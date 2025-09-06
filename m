From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-git-sh: add support for fish
Date: Sat, 06 Sep 2025 05:39:37 +0000
Message-ID: <439958.rc2326553852@nixpkgs.nixlore.dev>
In-Reply-To: <439958.rc2323041779@nixpkgs.nixlore.dev>
References: <439958@nixpkgs.nixlore.dev> <439958.rc2323041779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439958#discussion_r2326553852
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

> > Do we do anything like this anywhere else?
> 
> Could you elaborate on what you are referring to?
> 

Generally the best way to find out if something is a good idea is to see if it's a common pattern in the rest of the tree.

I don't mind approving it and seeing if a committer is happy with it, but I think the change to use `( ... )` for the subshell is a step backwards. Why not just have it be symmetrical, as you said? Probably either `bash` or `${bash}/bin/bash` is okay.

> > and existing users might not be too pleased at having fish pulled in as an extra dependency.
> 
> fish is only used during build. Unless I'm wrong this should be the immediate runtime dependencies:
> 
> ```
> $ nix-store -q --references $(nix-build . -A fzf-git-sh)
> /nix/store/0f4bvykzxsjvxh01jh1zai6s5jjlrach-gawk-5.3.2
> /nix/store/5ygilvgz6l47fw3x5ylb0cz1afgc3737-gnugrep-3.12
> /nix/store/7xqn2kis5gaa01r6p95zw700k4lw0lxp-bash-interactive-5.3p3
> /nix/store/ad5skbqn01fbmgwd0b879zy5x5skgxj1-util-linux-2.41.1-bin
> /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7
> /nix/store/bn3p3g6lsl0wa4ybrvik5rk4j5h3q7lb-findutils-4.10.0
> /nix/store/i74283mw5bncn16i0zbz0lvvq4sn0q87-gnused-4.9
> /nix/store/cab0dnn3zjxlsix6czda2ir4qbbm384n-xdg-utils-1.2.1
> /nix/store/knwxbgfgvx5yh9ia4pcjqngsjkjzpana-fzf-0.65.2
> /nix/store/ppck3pqlswksn1s8w75w8xsghv8hvbss-bat-0.25.0
> /nix/store/x8q8mkgdg0gypznlair237k2wbc5ylww-zsh-5.9
> /nix/store/zhv8ib8y1zfi76afddfnp8fmm562bgaa-git-2.50.1
> /nix/store/j29k69wxhn6yfa82xidcz44diq4fcw5b-fzf-git-sh-0-unstable-2025-08-31
> ```

Looks like you're right, thanks.
