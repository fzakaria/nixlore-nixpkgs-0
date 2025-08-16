From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: deprecate `fromHexString` on dodgy inputs
Date: Sat, 16 Aug 2025 16:08:09 +0000
Message-ID: <434218.rc2280490010@nixpkgs.nixlore.dev>
In-Reply-To: <434218.rc2280480935@nixpkgs.nixlore.dev>
References: <434218@nixpkgs.nixlore.dev> <434218.rc2280480935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434218#discussion_r2280490010
X-GitHub-Login: emilazy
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

I couldn’t find any examples of people using that in my GitHub search, and it’s inconsistent with the syntax of TOML and C (although Python does allow it). I’d prefer to err on the side of conservatism here so that we can buy ourselves back maximum freedom to determine the input space without (hopefully) breaking any existing users, though I’m not super fussed one way or the other here. We’re already in the territory of breaking the tests/examples out of necessity. Honestly I don’t even like the optional `0x` here, but there are users of it in the wild, so we shouldn’t break them without good reason; I think this is the most rigid non‐arbitrary format that covers everything I saw. (Well, possibly we could disallow mixed case in the actual digits too, but I don’t see the point.)
