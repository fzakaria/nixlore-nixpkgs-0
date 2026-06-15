From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Mon, 15 Jun 2026 13:06:09 +0000
Message-ID: <492436.rc3413669889@nixpkgs.nixlore.dev>
In-Reply-To: <492436.rc3406807916@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev> <492436.rc3406807916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#discussion_r3413669889
X-GitHub-Login: B4dM4n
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

I have never needed to use `BASH_SOURCE` until now. If I read it correctly, there is only a difference, if the script is sourced instead of executed (ignoring the arbitrary `$0` case, which probably also affects zsh).

As the script shouldn't/can't be sourced, there should not be a observable difference.

I changed it in the new branch anyway.
