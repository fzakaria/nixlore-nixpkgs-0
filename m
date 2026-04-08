From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia-chameleon-gnupg: add wrappers to mimic gpg
Date: Wed, 08 Apr 2026 19:45:43 +0000
Message-ID: <507547.rc3053781655@nixpkgs.nixlore.dev>
In-Reply-To: <507547.patch.ceb5ad8e3243@nixpkgs.nixlore.dev>
References: <507547@nixpkgs.nixlore.dev> <507547.patch.ceb5ad8e3243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507547#discussion_r3053781655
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

I don't like this idea that much, this prevents users from installing sequoia-chameleon-gnupg and gpg side by side (file collision).
