From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fw-fanctrl: support decimal temperature values
Date: Thu, 09 Oct 2025 00:30:26 +0000
Message-ID: <433987.rc2415294569@nixpkgs.nixlore.dev>
In-Reply-To: <433987.patch.8c8dc36a99bb@nixpkgs.nixlore.dev>
References: <433987@nixpkgs.nixlore.dev> <433987.patch.8c8dc36a99bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433987#discussion_r2415294569
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -7,6 +7,25 @@
> [...]
> +    s:
> +    builtins.match "^[0-9]+(\\.[0-9]{1,2})?$" s != null
> +    && (builtins.fromJSON s) >= 0
> +    && (builtins.fromJSON s) <= 100;
> +
> +  # Temperature type that accepts integers or strings with up to 2 decimal places
> +  # Strings are automatically converted to numbers using coercedTo
> +  temperatureType =

There exists `lib.types.numbers.between`

https://github.com/NixOS/nixpkgs/blob/1b427d432adaea88d256d93fec032a0cd59d8ef6/lib/types.nix#L485-498
