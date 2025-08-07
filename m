From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuba: 0.9.2 -> 0.10.0
Date: Thu, 07 Aug 2025 03:52:16 +0000
Message-ID: <431565.rc2258911669@nixpkgs.nixlore.dev>
In-Reply-To: <431565.rc2258821570@nixpkgs.nixlore.dev>
References: <431565@nixpkgs.nixlore.dev> <431565.rc2258821570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431565#discussion_r2258911669
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuba/package.nix b/pkgs/by-name/tu/tuba/package.nix
> @@ -83,7 +87,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    mesonFlags = [
> -    (lib.mesonBool "clapper" clapperSupport)
> +    (lib.mesonBool "clapper" (if clapperSupport then "enabled" else "disabled"))

I'm on x86_64-linux.

I get this error:

```
nixpkgs on  HEAD (32b284d) [!] took 28m43s at 20:39:20
❯ nix build .#tuba
error:
       … while evaluating 'strict' to select 'drvPath' on it
         at /builtin/derivation.nix:1:552:
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:208:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: assertion '((lib).isBool flag)' failed
       at /nix/store/k2j0sb250zkfakbjsb456pfyq4zy0b25-source/lib/strings.nix:2250:5:
         2249|     assert (lib.isString condition);
         2250|     assert (lib.isBool flag);
             |     ^
         2251|     mesonOption condition (lib.boolToString flag);
```

Isn't it [expecting](https://noogle.dev/f/lib/mesonBool) a `bool` for the second argument? `mesonBool :: string -> bool -> string`. Maybe locally you've removed usage of `mesonBool`.
