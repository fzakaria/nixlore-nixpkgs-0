From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] lib.systems: performance improvements
Date: Mon, 15 Jun 2026 15:54:01 +0000
Message-ID: <520174.rc3414802793@nixpkgs.nixlore.dev>
In-Reply-To: <520174.patch.add81e270cf5@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev> <520174.patch.add81e270cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174#discussion_r3414802793
X-GitHub-Login: MattSturgeon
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

I'd personally find it more maintainable[^1] to do something like:
```nix
let
  verify = type.verify or (_: true);
in
mapAttrs (
  name: value:
  assert verify value;
  { inherit name; } // value
);
```

Does that have a significant performance impact?

[^1]: because it is DRY-er; avoids defining the implementation logic twice
