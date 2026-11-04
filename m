From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Wed, 04 Nov 2026 00:51:36 +0000
Message-ID: <442017.rc4462282215@nixpkgs.nixlore.dev>
In-Reply-To: <442017.rc3344856668@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev> <442017.rc3344856668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#discussion_r4462282215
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

I implemented the simultaneous mutation.

Let's discuss in this thread: https://github.com/NixOS/nixpkgs/pull/442017/changes#r3693173439
