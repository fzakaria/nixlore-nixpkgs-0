From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] lib.strings: small performance cleanups
Date: Sat, 16 May 2026 02:08:10 +0000
Message-ID: <519085.rc3251827335@nixpkgs.nixlore.dev>
In-Reply-To: <519085.patch.ff92c9d15a51@nixpkgs.nixlore.dev>
References: <519085@nixpkgs.nixlore.dev> <519085.patch.ff92c9d15a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519085#discussion_r3251827335
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -733,15 +731,13 @@ rec {
> [...]
>          lib.strings.normalizePath: The argument (${toString s}) is a path value, but only strings are supported.
>              Path values are always normalised in Nix, so there's no need to call this function on them.
> -            This function also copies the path to the Nix store and returns the store path, the same as "''${path}" will, which may not be what you want.
> -            This behavior is deprecated and will throw an error in the future.''
> -      (
> -        builtins.foldl' (x: y: if y == "/" && hasSuffix "/" x then x else x + y) "" (stringToCharacters s)
> -      );
> +            This function also copies the path to the Nix store and returns the store path, the same as "''${path}" will, which may not be what you want.''

Well, not any more, so this should be dropped.
