From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nexusmods-app: 0.14.3 -> 0.15.2
Date: Fri, 15 Aug 2025 20:45:23 +0000
Message-ID: <433654.rc2279858104@nixpkgs.nixlore.dev>
In-Reply-To: <433654.patch.ba60a124f4ad@nixpkgs.nixlore.dev>
References: <433654@nixpkgs.nixlore.dev> <433654.patch.ba60a124f4ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433654#discussion_r2279858104
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -189,7 +191,7 @@ buildDotnetModule (finalAttrs: {
>      };
>    };
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = toString ./update.sh;

`toString` here was intentional, as in my testing `nix-instantiate --eval` would copy this to store if it was a path literal.

However this seems to be a quirk of `--raw`:

```sh
$ nix-instantiate --eval --raw --attr nexusmods-app.updateScript
/nix/store/56arpbw5l21axgxczhc9cx2q0ix0y0qj-update.sh

$ nix-instantiate --eval --attr nexusmods-app.updateScript
/home/matt/nixpkgs/nexus/pkgs/by-name/ne/nexusmods-app/update.sh
```

```suggestion
  passthru.updateScript = ./update.sh;
```
