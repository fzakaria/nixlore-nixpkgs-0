From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.meta-types: add binary either/both combinators
Date: Fri, 03 Jul 2026 03:30:50 +0000
Message-ID: <537659.rc3517310378@nixpkgs.nixlore.dev>
In-Reply-To: <537659.rc3516765844@nixpkgs.nixlore.dev>
References: <537659@nixpkgs.nixlore.dev> <537659.rc3516765844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537659#discussion_r3517310378
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta-types.nix b/lib/meta-types.nix
> @@ -145,7 +147,11 @@ lib.fix (self: {
>      in
>      {
>        name = "union<${concatStringsSep "," (map (t: t.name) types)}>";
> -      verify = v: any (func: func v) funcs;
> +      # Composed once at construction to avoid a closure allocation and an `any` primop call per verification.
> +      verify = foldl' (

It still has to iterate through each element. With `builtins.any`:
```nix
nix-repl> builtins.any (v: builtins.trace "evaluated" v) [ true false false false false ]             
trace: evaluated
true
```
vs. with this:
```nix
nix-repl> builtins.foldl' (acc: elem: builtins.trace "evaluated" acc || elem) true [ true false false false false ]
trace: evaluated
trace: evaluated
trace: evaluated
trace: evaluated
trace: evaluated
true
```
it'll run `false &&` on the last 4 elements, so it'll be very cheap, but it'd still be cheaper to just use `either`. Could also add a `both` for `intersection`.
