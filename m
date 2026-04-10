From: "state-plumber" <state-plumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia-chameleon-gnupg: add wrappers to mimic gpg
Date: Fri, 10 Apr 2026 08:01:24 +0000
Message-ID: <507547.rc3062957051@nixpkgs.nixlore.dev>
In-Reply-To: <507547.rc3053781655@nixpkgs.nixlore.dev>
References: <507547@nixpkgs.nixlore.dev> <507547.rc3053781655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507547#discussion_r3062957051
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

I should have explained this earlier, but `gpg-sq` is a replacement for `gpg`.
- Applications should never call `gpg-sq` instead of `gpg`. They call `gpg` or `gpgconf` and the implementation is selected at runtime. The current package does not provide a `gpg` program and is thus not immediately useful.
- Installing both `gnupg` and `sequoia-chameleon-gnupg` into the same profile is an error that should raised by Nix. It currently is not.
