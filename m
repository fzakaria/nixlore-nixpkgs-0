From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 22:11:14 +0000
Message-ID: <513858.rc3213963657@nixpkgs.nixlore.dev>
In-Reply-To: <513858.rc3213722287@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.rc3213722287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3213963657
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -806,9 +806,7 @@ let
>        );
>  
>      let
> -      env' = env // {
> -        ${if meta ? mainProgram then "NIX_MAIN_PROGRAM" else null} = meta.mainProgram;
> -      };
> +      env' = if meta ? mainProgram then env // { NIX_MAIN_PROGRAM = meta.mainProgram; } else env;

Just tried using `all` - it actually seems to cause a large regression.
```nix
        if all (v: isString v || isBool v || isInt v || isDerivation v) (attrValues env') then
          env'
        else
          foldl' (
            acc: n:
            let
              v = env'.${n};
            in
            if isString v || isBool v || isInt v || isDerivation v then
              acc
            else
              throw "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}." v
          ) env';
```
```json
{
  "attrset": {
    "lookups": "+23.23%",
    "merges": "+17.5%",
    "mergeCopies": "+6.11%"
  },
  "list": {
    "concats": "+27.78%"
  },
  "parser": {
    "expressions": "+4.75%"
  },
  "memory": {
    "envs": "+20.33%",
    "list": "+21.18%",
    "sets": "+7.93%",
    "symbols": "+0.69%",
    "values": "+10.36%",
    "total": "+9.85%"
  },
  "speed": {
    "primops": "+21.14%",
    "functionCalls": "+21.08%",
    "thunksMade": "+16.67%",
    "thunksAvoided": "+18.99%"
  }
}
```
Adding a trace to the foldl', it never gets triggered, so that's not the problem. I think the need to make an `attrValues` causes a large amount of extra memory to be allocated, while `mapAttrs` seems to be intelligent about preserving the old value.
