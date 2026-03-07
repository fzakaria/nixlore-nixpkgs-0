From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Sat, 07 Mar 2026 21:56:06 +0000
Message-ID: <497402.rc2900653157@nixpkgs.nixlore.dev>
In-Reply-To: <497402.patch.a59ff0d1231d@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev> <497402.patch.a59ff0d1231d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#discussion_r2900653157
X-GitHub-Login: me-and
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

This was a bug in my version of this code too, but I've just spotted it: this subscript should be run in a subshell, or it should reset the values of `dotglob` and `nullglob` to avoid unexpected environment changes for code running after this block.  That's much more important than unsetting `downloadedDirectory` and `downloadedFiles`!

I expect the easiest and safest option is running in a subshell, i.e. just wrapping this block in `( ... )`, so the environment changes only affect the subshell.
