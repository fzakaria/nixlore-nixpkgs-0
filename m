From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] naps2: fix scanner sharing service and add runtime dependency
Date: Tue, 17 Nov 2026 10:25:31 +0000
Message-ID: <587630.rc4598259526@nixpkgs.nixlore.dev>
In-Reply-To: <587630.rc4574048400@nixpkgs.nixlore.dev>
References: <587630@nixpkgs.nixlore.dev> <587630.rc4574048400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587630#discussion_r4598259526
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
> @@ -51,10 +53,12 @@ buildDotnetModule rec {
> [...]
>      libtiff
> +    libappindicator
>    ];
>  
>    postInstall = ''
> -    install -D NAPS2.Setup/config/linux/com.naps2.Naps2.desktop $out/share/applications/com.naps2.Naps2.desktop
> +    install -D NAPS2.Setup/config/linux/com.naps2.Naps2.desktop $out/share/applications/naps2.desktop
> +    printf '\nStartupWMClass=naps2\n' >> $out/share/applications/naps2.desktop

@magicquark they fixed it upstream with a patch checking the environment and setting the appid accordingly.
https://github.com/cyanfish/naps2/commit/8792f9a67a27a4d9aab722608c8583cef02c1c5d
