From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Sat, 07 Mar 2026 22:07:34 +0000
Message-ID: <497402.rc2900684286@nixpkgs.nixlore.dev>
In-Reply-To: <497402.patch.a59ff0d1231d@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev> <497402.patch.a59ff0d1231d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#discussion_r2900684286
X-GitHub-Login: me-and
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

Personally, I dislike nesting non-trivial Nix code inside a string using `${...}` string interpolation; I think it makes it much more difficult to work out what the final script will look like.

I'm aware this is personal preference, but I'd rather this were refactored to be closer to the separate definitions you've done for `flattenScript`/`finishScript`/`transmissionFinishScript`, or the style of the previous code of using separate blocks of concatenated code with `lib.optionalString`.
