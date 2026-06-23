From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "pkgs-lib/formats: Use .attrs.json where possible"
Date: Tue, 23 Jun 2026 14:49:56 +0000
Message-ID: <534609.rc3460677528@nixpkgs.nixlore.dev>
In-Reply-To: <534609.patch.efdeeebcb912@nixpkgs.nixlore.dev>
References: <534609@nixpkgs.nixlore.dev> <534609.patch.efdeeebcb912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534609#discussion_r3460677528
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -171,14 +169,15 @@ optionalAttrs allowAliases aliases
> [...]
>                __structuredAttrs = true;
>              }
>              ''
> -              valuePath="$TMPDIR/value"
> -              printf "%s" "$value" > "$valuePath"
> -              json2yaml "$valuePath" "$out"
> +              json2yaml ${
> +                # keys with null values are ommitted from the JSON with structured attrs

Alternative phrasing (throughout):

```suggestion
                # null attributes are omitted from NIX_ATTRS_JSON_FILE
```

(also typo: ommitted -> omitted)
