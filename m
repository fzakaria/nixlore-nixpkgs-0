From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-remote-build: permit non-integer speed factors
Date: Mon, 07 Sep 2026 10:54:24 +0000
Message-ID: <532764.rc3949013210@nixpkgs.nixlore.dev>
In-Reply-To: <532764.patch.751e776f6c37@nixpkgs.nixlore.dev>
References: <532764@nixpkgs.nixlore.dev> <532764.patch.751e776f6c37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532764#discussion_r3949013210
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-remote-build.nix b/nixos/modules/config/nix-remote-build.nix
> @@ -159,12 +159,12 @@ in
>                  '';
>                };
>                speedFactor = mkOption {
> -                type = types.int;
> +                type = types.numbers.positive;

https://github.com/NixOS/nix/blob/cc06c406c06e3cc93b138457843657bf4831f39e/src/libstore/machines.cc#L31

Maybe allow for `0` as well, just for backwards compat?

```suggestion
                type = types.numbers.nonnegative;
```
