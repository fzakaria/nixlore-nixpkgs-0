From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: deprecate `fromHexString` on dodgy inputs
Date: Sat, 16 Aug 2025 15:42:00 +0000
Message-ID: <434218.rc2280480935@nixpkgs.nixlore.dev>
In-Reply-To: <434218.patch.3c7d67da23cd@nixpkgs.nixlore.dev>
References: <434218@nixpkgs.nixlore.dev> <434218.patch.3c7d67da23cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434218#discussion_r2280480935
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -1119,14 +1119,21 @@ in
>      ```
>    */
>    fromHexString =
> -    value:
> +    str:
>      let
> -      noPrefix = lib.strings.removePrefix "0x" (lib.strings.toLower value);
> +      match = builtins.match "(0x)?([0-7]?[0-9A-Fa-f]{1,15})" str;

maybe should be case insensitive in the 0x part? idk. we did have a test for it working.
