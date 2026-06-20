From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] lib.systems: performance improvements
Date: Sat, 20 Jun 2026 20:52:39 +0000
Message-ID: <520174.rc3447490979@nixpkgs.nixlore.dev>
In-Reply-To: <520174.rc3414802793@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev> <520174.rc3414802793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174#discussion_r3447490979
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -46,20 +48,19 @@ let
> [...]
> +      in
> +      mapAttrs (
> +        name: value:
> +        assert verify value;
> +        { inherit name; } // value
> +      )
> +    else
> +      mapAttrs (name: value: { inherit name; } // value);

Barely significant, since `setTypes` is only ever called on known data. I prefer the aesthetics of the old version, but I'll use yours.
