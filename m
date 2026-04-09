From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia-chameleon-gnupg: add wrappers to mimic gpg
Date: Thu, 09 Apr 2026 14:57:23 +0000
Message-ID: <507547.rc3058723263@nixpkgs.nixlore.dev>
In-Reply-To: <507547.rc3053781655@nixpkgs.nixlore.dev>
References: <507547@nixpkgs.nixlore.dev> <507547.rc3053781655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507547#discussion_r3058723263
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
> @@ -33,6 +37,26 @@ rustPlatform.buildRustPackage rec {
>      sqlite
>    ];
>  
> +  postInstall = ''
> +    # Wrap to find gpg-agent from GnuPG.
> +    makeWrapper $out/bin/gpg-sq $out/bin/gpg \

A little more context on this (I'm an upstream developer on Sequoia-PGP): The intended purpose of `sequoia-chameleon-gnupg` is to be a drop-in replacement for GnuPG with 1:1 CLI compatibility. In Debian, installing chameleon and _replacing_ the gpg & gpgv are split into their own packages `gpg-from-sq` and `gpgv-from-sq`. Practically though there is little use in having both sq-gpg and gpg in your PATH side-by-side.

I do wonder what happens if one includes both gnupg and sequoia-chameleon-gnupg in their system packages list? How does nix determine which package takes precedent?

for reference here's debian's wiki entry on sequoia-chameleon-gnupg: https://wiki.debian.org/OpenPGP/Sequoia#sequoia-chameleon-gnupg.2C_a_drop-in_replacement_for_GnuPG
