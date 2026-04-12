From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia-chameleon-gnupg: add wrappers to mimic gpg
Date: Sun, 12 Apr 2026 09:32:00 +0000
Message-ID: <507547.rc3069271395@nixpkgs.nixlore.dev>
In-Reply-To: <507547.rc3053781655@nixpkgs.nixlore.dev>
References: <507547@nixpkgs.nixlore.dev> <507547.rc3053781655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507547#discussion_r3069271395
X-GitHub-Login: doronbehar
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

> Can anyone come up with an example of where `gpg-sq` is used instead of `gpg`? I can't imagine one.

Here's a scenario where it is useful to have `gpg-sq` not aliased to `gpg`: A user wishes to test sequoia-chameleon-gnupg without marrying to it, so they open [the mentioned Debian WiKi page](https://wiki.debian.org/OpenPGP/Sequoia#sequoia-chameleon-gnupg.2C_a_drop-in_replacement_for_GnuPG), and try to manually put a binary in say `~/.bin/gpg` that will simply call `gpg-sq` or be symlinked to it. This way they can test it without removing gpg from their system profile.

However, with this PR merged, I am pretty sure the same effect can be accomplished with `nix profile install` right?

If you keep the PR as is, I'd still add a `meta.priority` to it so it will overcome the `meta.priority` of `gnupg`.
