From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Tue, 02 Jun 2026 22:33:38 +0000
Message-ID: <442017.rc3344856668@nixpkgs.nixlore.dev>
In-Reply-To: <442017.patch.2f1e987df5ba@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev> <442017.patch.2f1e987df5ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#discussion_r3344856668
X-GitHub-Login: SomeoneSerge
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

As I express in https://discourse.nixos.org/t/structured-cmakeflags-attrs/6261/7?, I believe this soooort of would be one of those places that need to mutate the JSON file simultaneously with mutating the environment? But that's tangential to this PR of course
