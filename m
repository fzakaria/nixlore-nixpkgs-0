From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Wed, 03 Jun 2026 14:35:16 +0000
Message-ID: <442017.rc3349343232@nixpkgs.nixlore.dev>
In-Reply-To: <442017.rc3344856668@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev> <442017.rc3344856668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#discussion_r3349343232
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -1,14 +1,146 @@
> [...]
> +    local valCanonical
> +    nop "${valCanonical=$(canonicalizeCMakeBool "$valIn")}" || exit 1
> +    if [[ "$valCanonical" != ON ]]; then
> +        false
> +    fi
> +}
> +
> +concatCMakeEntryFlagsTo() {

I'm not entirely sure why you would like to mutate `$NIX_ATTRS_JSON_FILE`.

For the use case of PR #519925, I also recommend looking at
- PR #512469
- The [`jo` utility](https://github.com/jpmens/jo)
