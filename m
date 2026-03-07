From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Sat, 07 Mar 2026 22:44:53 +0000
Message-ID: <497402.rc2900747161@nixpkgs.nixlore.dev>
In-Reply-To: <497402.rc2900684286@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev> <497402.rc2900684286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#discussion_r2900747161
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtorrent/default.nix b/pkgs/build-support/fetchtorrent/default.nix
> @@ -112,61 +126,41 @@ runCommand name
> [...]
> +  ''
> +    export HOME=$TMP
> +    mkdir -p $out
> +    export downloadedDirectory=${
> +      if flatten' then "$(mktemp -d $out/downloadedDirectory.XXXXXXXXXX)" else "$out"
> +    }
> +    port="$(shuf -n 1 -i 49152-65535)"
> +    ${

I've switched to an external if/else with a separate shared setup script. LGTY?
