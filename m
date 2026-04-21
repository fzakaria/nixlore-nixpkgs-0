From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia-chameleon-gnupg: add wrappers to mimic gpg
Date: Tue, 21 Apr 2026 11:48:15 +0000
Message-ID: <507547.rc3117182497@nixpkgs.nixlore.dev>
In-Reply-To: <507547.rc3078241103@nixpkgs.nixlore.dev>
References: <507547@nixpkgs.nixlore.dev> <507547.rc3078241103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507547#discussion_r3117182497
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
> @@ -33,6 +37,26 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      --subst-var-by gpgconf ${lib.getExe' gnupg "gpgconf"} \
> +      --subst-var-by sed ${lib.getExe' gnused "sed"} \
> +      --subst-var out
> +
> +    # Additional wrappers.
> +    chmod +x $out/bin/gpgconf
> +    ln -s gpg $out/bin/gpg2
> +    ln -s ${gnupg}/bin/gpg $out/bin/gpg-g10code

> Maybe use `lib.getExe'` here too? Sorry I noticed this only now.

@state-plumber this comment is not addressed... Should be good other then that.
