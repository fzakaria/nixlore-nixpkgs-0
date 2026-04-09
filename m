From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia-chameleon-gnupg: add wrappers to mimic gpg
Date: Thu, 09 Apr 2026 23:01:01 +0000
Message-ID: <507547.rc3061125671@nixpkgs.nixlore.dev>
In-Reply-To: <507547.rc3053781655@nixpkgs.nixlore.dev>
References: <507547@nixpkgs.nixlore.dev> <507547.rc3053781655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507547#discussion_r3061125671
X-GitHub-Login: NickCao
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

> I do wonder what happens if one includes both gnupg and sequoia-chameleon-gnupg in their system packages list? 

The build should fail due to the conflict.

> How does nix determine which package takes precedent?

There's meta.priority, If we are to shadow the original gpg this should be set to a higher value.
