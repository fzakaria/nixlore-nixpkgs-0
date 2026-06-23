From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "pkgs-lib/formats: Use .attrs.json where possible"
Date: Tue, 23 Jun 2026 18:11:53 +0000
Message-ID: <534609.rc3461928220@nixpkgs.nixlore.dev>
In-Reply-To: <534609.rc3460677528@nixpkgs.nixlore.dev>
References: <534609@nixpkgs.nixlore.dev> <534609.rc3460677528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534609#discussion_r3461928220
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

> "null attribute" can be "attribute with null key" or "attribute with null value"

I see your point, but I'm not sure I agree that this is actually ambiguous.

In nix, all attribute keys must be strings. If you assign a value to a null-keyed attribute, then that attribute is discarded. Therefore it is impossible to ever have a null-keyed attribute.

---

Regardless, I'm in favour of trying to keep comments clear, so long as they don't become so verbose that nobody reads them. 😅
