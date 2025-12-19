From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchurl: builder.sh: handle `urls` as a Bash array
Date: Fri, 19 Dec 2025 11:54:19 +0000
Message-ID: <471851.rc2634859740@nixpkgs.nixlore.dev>
In-Reply-To: <471851.rc2632483589@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev> <471851.rc2632483589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851#discussion_r2634859740
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -142,18 +142,20 @@ for url in "${urls[@]}"; do
> [...]
>              done
>          fi
>      fi
>  done
> -urls="$urls2"
> +urls=("${urlsResolved[@]}")
> +
> +unset urlsResolved

This would further change how `postFetch` would access the URL list. Should we add a release note entry about this fix?

I haven't found any `fetchurl`'s `postFetch` referencing `"$urls"`, but a close example is `fetchelpa` referencing `$url`, the URL of the successful download.

https://github.com/NixOS/nixpkgs/blob/4f0dadbf38ee4cf4cc38cbc232b7708fddf965bc/pkgs/applications/editors/emacs/elisp-packages/fetchelpa.nix#L18-L22
