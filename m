From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: support container-only nspawn nixos tests on darwin
Date: Thu, 24 Sep 2026 08:38:10 +0000
Message-ID: <563416.rc4091570424@nixpkgs.nixlore.dev>
In-Reply-To: <563416.patch.d6c82714075f@nixpkgs.nixlore.dev>
References: <563416@nixpkgs.nixlore.dev> <563416.patch.d6c82714075f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563416#discussion_r4091570424
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/meta.nix b/nixos/lib/testing/meta.nix
> @@ -76,9 +76,12 @@ in
> [...]
> -              default = lib.platforms.linux ++ lib.optionals (config.containers == { }) lib.platforms.darwin;
> +              default =
> +                lib.platforms.linux
> +                ++ lib.optionals (config.containers == { } || config.nodes == { }) lib.platforms.darwin;
>                defaultText = literalMD ''
> -                `lib.platforms.linux ++ lib.platforms.darwin` when no containers are configured; otherwise `lib.platforms.linux`.
> +                Linux, plus Darwin unless both virtual machines and containers
> +                are configured.

```suggestion
                Linux is supported in all cases. Darwin is only supported for tests that run solely VMs or solely containers.
```

Only a nitpick, but i found the existing wording easy to misunderstand.
