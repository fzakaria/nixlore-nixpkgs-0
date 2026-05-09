From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 22:25:05 +0000
Message-ID: <513858.rc3213978045@nixpkgs.nixlore.dev>
In-Reply-To: <513858.rc3213722287@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.rc3213722287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3213978045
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

I did find a savings on the same line, though - rather than doing
```nix
  env' = if meta ? mainProgram then env // { NIX_MAIN_PROGRAM = meta.mainProgram; } else env;
```
Doing:
```nix
  env' = if attrs ? meta.mainProgram then env // { NIX_MAIN_PROGRAM = attrs.meta.mainProgram; } else env;
```
Gives a great diff. Since we define `meta` in the same let block as the result of calling commonMeta, the reference to it here means we have to actually evaluate it to check the names. Avoiding this means we can keep it as an uncalled thunk most of the time.
```json
{
  "attrset": {
    "lookups": "-4.98%",
    "merges": "-5.38%",
    "mergeCopies": "-0.85%"
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": null
  },
  "memory": {
    "envs": "-1.51%",
    "list": "-0.06%",
    "sets": "-1.78%",
    "symbols": null,
    "values": "-2.55%",
    "total": "-1.91%"
  },
  "speed": {
    "primops": "-2.23%",
    "functionCalls": "-0.53%",
    "thunksMade": "-4.25%",
    "thunksAvoided": "-2.07%"
  }
}
```
