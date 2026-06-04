From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: Use .attrs.json directly for TOML
Date: Thu, 04 Jun 2026 19:16:15 +0000
Message-ID: <528060.rc3358308484@nixpkgs.nixlore.dev>
In-Reply-To: <528060.patch.1cc9c0cf12ed@nixpkgs.nixlore.dev>
References: <528060@nixpkgs.nixlore.dev> <528060.patch.1cc9c0cf12ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528060#discussion_r3358308484
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -472,14 +472,12 @@ optionalAttrs allowAliases aliases
> [...]
>                preferLocalBuild = true;
>                __structuredAttrs = true;
>              }
>              ''
> -              valuePath="$TMPDIR/value"
> -              printf "%s" "$value" > "$valuePath"
> -              json2x toml "$valuePath" "$out"
> +              json2x --unwrap value toml "$NIX_ATTRS_JSON_FILE" "$out"

This is very nitpicky (and not blocking), but I wonder if

```suggestion
              json2x toml --unwrap value "$NIX_ATTRS_JSON_FILE" "$out"
```

may read better?

I read it almost as "JSON to _x_, where _x_ is TOML" or even "JSON to TOML".

Or in full, "convert JSON to TOML, unwrapping `value` from `$NIX_ATTRS_JSON_FILE` into `$out`"
