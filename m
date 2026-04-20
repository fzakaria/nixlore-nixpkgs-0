From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia-chameleon-gnupg: add wrappers to mimic gpg
Date: Mon, 20 Apr 2026 21:56:20 +0000
Message-ID: <507547.rc3113904022@nixpkgs.nixlore.dev>
In-Reply-To: <507547.rc3053781655@nixpkgs.nixlore.dev>
References: <507547@nixpkgs.nixlore.dev> <507547.rc3053781655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507547#discussion_r3113904022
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

> Waiting for @NickCao's opinion on this...

Yeah, having it fail would be better than a silent override. If desired, users can always do lib.setPrio.
