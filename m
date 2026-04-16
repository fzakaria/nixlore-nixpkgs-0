From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lib/make-options-doc: use structuredAttrs instead of passAsFile
Date: Thu, 16 Apr 2026 16:01:47 +0000
Message-ID: <498932.rc3094595054@nixpkgs.nixlore.dev>
In-Reply-To: <498932.patch.a64df99abac4@nixpkgs.nixlore.dev>
References: <498932@nixpkgs.nixlore.dev> <498932.patch.a64df99abac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498932#discussion_r3094595054
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -214,22 +214,24 @@ rec {
> [...]
> -
> -          TOUCH_IF_DB=$dst/.used-docbook \
> -          python ${./mergeJSON.py} \
> -            ${lib.optionalString warningsAreErrors "--warnings-are-errors"} \
> -            $baseJSON $optionsPath \
> -            > $dst/options.json
> +        optionsPath=$TMPDIR/options
> +        printf "%s" "$options" > "$optionsPath"

Do we risk running into "argument length limits" when passing the options json around as a shell variable?

We could avoid the extra file IO and shell variable use by having `mergeJSON.py` read directly from `NIX_ATTRS_JSON_FILE`.
