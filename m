From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "pkgs-lib/formats: Use .attrs.json where possible"
Date: Tue, 23 Jun 2026 17:15:53 +0000
Message-ID: <534609.rc3461599046@nixpkgs.nixlore.dev>
In-Reply-To: <534609.rc3460702883@nixpkgs.nixlore.dev>
References: <534609@nixpkgs.nixlore.dev> <534609.rc3460702883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534609#discussion_r3461599046
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -146,14 +146,12 @@ optionalAttrs allowAliases aliases
> [...]
>                preferLocalBuild = true;
>                __structuredAttrs = true;
>              }
>              ''
> -              valuePath="$TMPDIR/value"
> -              printf "%s" "$value" > "$valuePath"
> -              jq . "$valuePath" > $out
> +              jq .value "$NIX_ATTRS_JSON_FILE" > $out

> Yes, added a comment.

Sorry, I wasn't asking for a comment. I was just giving (positive) review feedback 😅
