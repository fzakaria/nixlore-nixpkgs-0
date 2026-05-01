From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lib/make-options-doc: use structuredAttrs instead of passAsFile
Date: Fri, 01 May 2026 12:57:44 +0000
Message-ID: <498932.rc3173231751@nixpkgs.nixlore.dev>
In-Reply-To: <498932.rc3094595054@nixpkgs.nixlore.dev>
References: <498932@nixpkgs.nixlore.dev> <498932.rc3094595054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498932#discussion_r3173231751
X-GitHub-Login: SFrijters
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

`printf` is a shell builtin and avoids the argument length limits (unlike e.g. `echo`).

But I've followed your suggestion to avoid that intermediate step altogether.
