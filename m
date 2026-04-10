From: "state-plumber" <state-plumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia-chameleon-gnupg: add wrappers to mimic gpg
Date: Fri, 10 Apr 2026 07:52:11 +0000
Message-ID: <507547.rc3062915187@nixpkgs.nixlore.dev>
In-Reply-To: <507547.rc3053781655@nixpkgs.nixlore.dev>
References: <507547@nixpkgs.nixlore.dev> <507547.rc3053781655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507547#discussion_r3062915187
X-GitHub-Login: state-plumber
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

> The gpgconf is a utility to automatically and reasonable safely query and modify configuration files in the .gnupg home directory. It is designed not to be invoked manually by the user, but automatically by graphical user interfaces (GUI).

https://www.gnupg.org/documentation/manuals/gnupg24/gpgconf.1.html

> make sure that gpgconf
points to the Chameleon, because many programs invoke gpgconf to
find the location of gpg, notably those that use GPGME.
https://gitlab.com/sequoia-pgp/sequoia-chameleon-gnupg#take-precedence-using-path
https://www.gnupg.org/documentation/manuals/gnupg24/gpgconf.1.html
