From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: Use .attrs.json where possible
Date: Thu, 04 Jun 2026 18:11:20 +0000
Message-ID: <524404.rc3358025230@nixpkgs.nixlore.dev>
In-Reply-To: <524404.rc3329893195@nixpkgs.nixlore.dev>
References: <524404@nixpkgs.nixlore.dev> <524404.rc3329893195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524404#discussion_r3358025230
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -471,14 +465,12 @@ optionalAttrs allowAliases aliases
> [...]
>                preferLocalBuild = true;
>                __structuredAttrs = true;
>              }
>              ''
> -              valuePath="$TMPDIR/value"
> -              printf "%s" "$value" > "$valuePath"
> -              json2toml "$valuePath" "$out"
> +              json2toml --unwrap value "$NIX_ATTRS_JSON_FILE" "$out"

Put TOML stuff in a separate PR: https://github.com/NixOS/nixpkgs/pull/528060
