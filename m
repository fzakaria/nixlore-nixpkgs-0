From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: Use .attrs.json directly for TOML
Date: Fri, 05 Jun 2026 13:49:21 +0000
Message-ID: <528060.rc3363074852@nixpkgs.nixlore.dev>
In-Reply-To: <528060.rc3358308484@nixpkgs.nixlore.dev>
References: <528060@nixpkgs.nixlore.dev> <528060.rc3358308484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528060#discussion_r3363074852
X-GitHub-Login: YorikSar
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

I'd rather see `json2x toml --unwrap value < "$NIX_ATTRS_JSON_FILE" > "$out"`, but don't want to override the original intent.
Changed the order as you suggest.
