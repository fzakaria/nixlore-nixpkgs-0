From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: Add IEEE longdouble format
Date: Mon, 11 Aug 2025 15:29:42 +0000
Message-ID: <432809.rc2267136734@nixpkgs.nixlore.dev>
In-Reply-To: <432809.rc2266873913@nixpkgs.nixlore.dev>
References: <432809@nixpkgs.nixlore.dev> <432809.rc2266873913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432809#discussion_r2267136734
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -926,6 +926,32 @@ rec {
> [...]
> +      "microblaze" = "IEEE_DOUBLE_BE";
> +      "microblazeel" = "IEEE_DOUBLE_LE";
> +      "mips" = "IEEE_DOUBLE_BE";
> +      "mips64" = "IEEE_QUAD_BE";
> +      "mips64el" = "IEEE_QUAD_LE";
> +      "mipsel" = "IEEE_DOUBLE_LE";
> +      "powerpc64" = "IEEE_QUAD_BE"; # on modern Linux (POWER9+)
> +      "powerpc64le" = "IEEE_QUAD_LE"; # recent distros switched to IEEE quad

No, just on endianness & CPU age. Proper IEEE-conformant `long double` was introduced in hardware long after powerpc64, so that one will prolly need to stick with either IBM 128-bit / double-double / however you want to call the monstrosity that was inherited from AIX - unless the targeted CPU is new enough to support it.

For powerpc64le, it *should* be acceptable to use the IEEE-754 quad-precision type? [Red Hat](https://developers.redhat.com/articles/2023/05/16/benefits-fedora-38-long-double-transition-ppc64le#background_of_the_floating_point_format) indicates that it's implemented in hardware since POWER9, and can be emulated on POWER8 - the latter is the initial support point for powerpc64le.

https://github.com/NixOS/nixpkgs/blob/ab1f3b61279dfe63cdc938ed90660b99e9d46619/pkgs/development/compilers/gcc/common/platform-flags.nix#L20-L45

But I don't have hardware that supports running in little-endian mode, or is modern enough to be covered by the range of CPUs that support this feature, so my knowledge ends there.

---

tl;dr, IEEE quad on powerpc64le *should* be fine I think. powerpc64 should stick with ~~either IEEE double or, if supported,~~ IBM quad (`IBM_DOUBLE_DOUBLE_BE` in numpy).

Edit: Also, as indicated by the snippet above, we *kinda* already have a IEEE long double format option: `<platform>.gcc.long-double-format` is used on powerpc64le to select between IBM and IEEE long double formats for GCC. So whatever solution comes out of this PR should maybe make sure to mesh well and be in sync with that.
