From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Fri, 12 Jun 2026 23:47:29 +0000
Message-ID: <492436.rc3406807916@nixpkgs.nixlore.dev>
In-Reply-To: <492436.patch.b555e11d5a05@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev> <492436.patch.b555e11d5a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#discussion_r3406807916
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/update.sh b/pkgs/by-name/au/authentik/update.sh
> @@ -0,0 +1,190 @@
> [...]
> +done
> +
> +shift $((OPTIND-1))
> +if [[ $# -gt 0 && "$1" = "--" ]]; then
> +  shift
> +fi
> +
> +root="$(dirname "$(readlink -f "$0")")"

This isn't *zsh*, so using `BASH_SOURCE` makes sense: https://stackoverflow.com/questions/35006457/choosing-between-0-and-bash-source
