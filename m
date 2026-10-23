From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] audiobookshelf: reduce closure size
Date: Fri, 23 Oct 2026 23:06:44 +0000
Message-ID: <576710.rc4364949859@nixpkgs.nixlore.dev>
In-Reply-To: <576710.rc4336510158@nixpkgs.nixlore.dev>
References: <576710@nixpkgs.nixlore.dev> <576710.rc4336510158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576710#discussion_r4364949859
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
> @@ -60,6 +74,18 @@ buildNpmPackage (finalAttrs: {
>      "nixpkgs"
>    ];
>  
> +  preInstall = ''
> +    rm -r \

@tebriel It differs by line
- `{.bin,@types}`: essentially free to keep or delete, so I just threw them in
- `sqlite3/{binding.gyp,deps,src}`: this is responsible for ~3 MiB of the output size, mostly from the bundled `sqlite` tarball
- `sqlite3/build/...`: these are the `node-gyp` intermediates. They record store paths, so they are responsible for ~185 MiB/13 paths in the runtime closure, including `npm` and `python3`
- type declarations/source maps (`find`, now `globstar`): this is another ~7MiB of unused output

The `sqlite3` paths all appear to be reasonably stable IMO. At least, without using the `-f` flag we should hit a build failure early if anything moves.

Multiple other packages also use this or a similar patter currently (e.g. `anytype`, `bruno-cli`, `immich`, `bitwarden-cli`, ...), but I do agree that it's ugly. It would be very cool if it was handled by `npmConfigHook` automatically for everyone, but wading into nixpkgs tooling isn't something I've tried before.

@pbsds Good point on readability with `globstar` instead of `find`; I made the change.
