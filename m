From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Sat, 07 Mar 2026 22:43:31 +0000
Message-ID: <497402.rc2900745785@nixpkgs.nixlore.dev>
In-Reply-To: <497402.rc2900653157@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev> <497402.rc2900653157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#discussion_r2900745785
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtorrent/default.nix b/pkgs/build-support/fetchtorrent/default.nix
> @@ -31,57 +31,37 @@ let
> [...]
> -  transmissionFinishScript = writeShellScript "fetch-bittorrent-done.sh" ''
> -    ${postUnpack}
> -    # Flatten the directory, so that only the torrent contents are in $out, not
> -    # the folder name
> -    shopt -s dotglob
> -    mv -v $downloadedDirectory/*/* $out
> +  flattenScript = ''
> +    shopt -s dotglob nullglob

Ah, good catch! I've wrapped it in a sub-shell. That should also avoid the need to unset variables.
