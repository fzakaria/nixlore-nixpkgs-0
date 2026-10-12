From: "AlexAntonik" <AlexAntonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elogind: fix license
Date: Mon, 12 Oct 2026 20:11:56 +0000
Message-ID: <573311.rc4251931770@nixpkgs.nixlore.dev>
In-Reply-To: <573311.rc4251415789@nixpkgs.nixlore.dev>
References: <573311@nixpkgs.nixlore.dev> <573311.rc4251415789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573311#discussion_r4251931770
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elogind/package.nix b/pkgs/by-name/el/elogind/package.nix
> @@ -135,7 +135,13 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://github.com/elogind/elogind";
>      description = "systemd project's 'logind', extracted to a standalone package";
>      platforms = lib.platforms.linux; # probably more
> -    license = lib.licenses.lgpl21Plus;
> +    license =
> +      with lib.licenses;
> +      AND [

Thanks! I went with AND because per the [SPDX spec](https://spdx.github.io/spdx-spec/v2.3.1/SPDX-license-expressions/#d1-overview), the concluded license of a package built from parts under different licenses is the conjunction of all of them (e.g. LGPL-2.1-only AND BSD-3-Clause for a binary linked from sources under different licenses) - distributing the whole means complying with all three.

A flat list doesn't express how the licenses relate, so checks like those in `check-meta.nix` end up guessing: the list is already treated as `AND` for freeness and blocklisting, but as `OR` for allowlisting. lib.licenses.`AND` states the intent explicitly - `isFree/containsLicenses/toSPDX` handle it consistently and produce a valid SPDX expression, which a list can't.

I couldn't find anywhere how compound cases like this are supposed to be handled - if there's guidance I've missed, happy to switch.


(This comment translated with AI assistance.)
