From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve: 2024-09-18 -> 2024-09-20
Date: Thu, 14 Aug 2025 08:39:45 +0000
Message-ID: <433594.rc2275917987@nixpkgs.nixlore.dev>
In-Reply-To: <433594.rc2275911986@nixpkgs.nixlore.dev>
References: <433594@nixpkgs.nixlore.dev> <433594.rc2275911986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433594#discussion_r2275917987
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-serve/package.nix b/pkgs/by-name/ni/nix-serve/package.nix
> @@ -6,14 +6,13 @@
> [...]
>  let
> -  rev = "77ffa33d83d2c7c6551c5e420e938e92d72fec24";
> -  sha256 = "sha256-MJRdVO2pt7wjOu5Hk0eVeNbk5bK5+Uo/Gh9XfO4OlMY=";
> -  nix = nixVersions.nix_2_24;
> -  inherit (nix.perl-bindings) perl;
> +  rev = "a7e046db4b29d422fc9aac60ea6b82b31399951a";
> +  sha256 = "sha256-6ZQ0OLijq6UtOtUqRdFC19+helhU0Av6MvGCZf6XmcQ=";
> +  nix = nixVersions.stable;

Can be a footgun, not sure if lix still doing the overlay thing because:

```
% nix-build -A lix.perl-bindings
error: attribute 'perl-bindings' in selection path 'lix.perl-bindings' not found
┏━ 1 Errors:
┃ error: attribute 'perl-bindings' in selection path 'lix.perl-bindings' not found
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 10:38:31 after 0s
```

Had some bug reports coming up in other projects because of that overlay.
