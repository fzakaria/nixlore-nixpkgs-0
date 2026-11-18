From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS/mosh: add timeout configuration
Date: Wed, 18 Nov 2026 15:07:44 +0000
Message-ID: <515070.rc4616137503@nixpkgs.nixlore.dev>
In-Reply-To: <515070.patch.e1da057f3698@nixpkgs.nixlore.dev>
References: <515070@nixpkgs.nixlore.dev> <515070.patch.e1da057f3698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515070#discussion_r4616137503
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mosh.nix b/nixos/modules/programs/mosh.nix
> @@ -27,6 +27,38 @@ in
> [...]
> +        week) or 3592000 (30 days).  Otherwise, `mosh-server` will wait
> +        indefinitely for a client to reappear.  This is somewhat similar to the
> +        `TMOUT` variable found in many Bourne shells.  However, it is not a
> +        login-session inactivity timeout; it only applies to network
> +        connectivity.
> +      '';
> +      default = null;
> +      type = lib.types.nullOr lib.types.numbers.positive;

```suggestion
      type = lib.types.nullOr lib.types.ints.positive;
```
