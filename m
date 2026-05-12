From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] resholve: fix finalAttrs compatibility
Date: Tue, 12 May 2026 10:44:02 +0000
Message-ID: <518513.rc3225721199@nixpkgs.nixlore.dev>
In-Reply-To: <518513.patch.2ced86238bcd@nixpkgs.nixlore.dev>
References: <518513@nixpkgs.nixlore.dev> <518513.patch.2ced86238bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518513#discussion_r3225721199
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
> @@ -219,54 +219,61 @@ rec {
> [...]
> -        };
> +        # not sure if we should retain or purge kludgy attrs
> +        passthru =
> +          (removeAttrs unresholved.passthru [
> +            "pname"
> +            "postResholve"
> +            "solutions"
> +          ])

Exposing `solutions` and `postResholved` via `passthru` instead of `unresholved.passthru` seems more ergonomic.

```suggestion
          unresholved.passthru
```

It is also okay if we would like to access them by `unresholved.solutions`

```suggestion
          (removeAttrs unresholved.passthru [
            "postResholve"
            "solutions"
          ])
```
