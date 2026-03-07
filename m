From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Sat, 07 Mar 2026 22:05:01 +0000
Message-ID: <497402.rc2900679887@nixpkgs.nixlore.dev>
In-Reply-To: <497402.patch.a59ff0d1231d@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev> <497402.patch.a59ff0d1231d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#discussion_r2900679887
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtorrent/default.nix b/pkgs/build-support/fetchtorrent/default.nix
> @@ -112,61 +126,41 @@ runCommand name
> [...]
> -        ${postFetch}
> -      ''
> -  )
> +  ''
> +    export HOME=$TMP
> +    mkdir -p $out
> +    export downloadedDirectory=${
> +      if flatten' then "$(mktemp -d $out/downloadedDirectory.XXXXXXXXXX)" else "$out"

It's a rare failure mode, but I'd want to put the `mktemp` command on a separate line to avoid `mktemp` errors being masked. This is [ShellCheck's SC2155](https://www.shellcheck.net/wiki/SC2155).
