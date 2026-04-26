From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: small performance wins
Date: Sun, 26 Apr 2026 19:51:11 +0000
Message-ID: <513729.rc3144065815@nixpkgs.nixlore.dev>
In-Reply-To: <513729.patch.9c56dc667093@nixpkgs.nixlore.dev>
References: <513729@nixpkgs.nixlore.dev> <513729.patch.9c56dc667093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513729#discussion_r3144065815
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -823,9 +823,8 @@ let
>        );
>  
>      let
> -      mainProgram = meta.mainProgram or null;
>        env' = env // {
> -        ${if mainProgram != null then "NIX_MAIN_PROGRAM" else null} = mainProgram;
> +        ${if meta ? mainProgram then "NIX_MAIN_PROGRAM" else null} = meta.mainProgram;
>        };

This causes `env'.mainProgram` to be `null` if `meta.mainProgram` is set to `null`, which then causes a throw:

```
shion:~
❭ nix eval --impure --expr 'with import (builtins.getFlake "nixpkgs") {}; stdenv.mkDerivation { name = "a"; meta.mainProgram = null; }'
«derivation /nix/store/2lrgx7i8045q3mka4lj770gyi8dsqhfj-a.drv»

shion:~
❭ nix eval --impure --expr 'with import (builtins.getFlake "github:NixOS/nixpkgs/pull/513729/merge") {}; stdenv.mkDerivation { name = "a"; meta.mainProgram = null; }'
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `NIX_MAIN_PROGRAM` attribute is of type null.

       note: trace involved the following derivations:
       derivation 'a'
```

I don’t know if this is a big deal (are there expectations around how setting things to `null` in `meta` should behave?), but it is a behavioural change.
