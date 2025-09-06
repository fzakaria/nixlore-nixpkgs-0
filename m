From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-git-sh: add support for fish
Date: Sat, 06 Sep 2025 14:12:06 +0000
Message-ID: <439958.rc2327503457@nixpkgs.nixlore.dev>
In-Reply-To: <439958.rc2323041779@nixpkgs.nixlore.dev>
References: <439958@nixpkgs.nixlore.dev> <439958.rc2323041779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439958#discussion_r2327503457
X-GitHub-Login: xbreak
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

Changed to use `${bash}/bin/bash -c "source $out/share/${pname}/fzf-git.sh"`.
