From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] naps2: fix scanner sharing service and add runtime dependency
Date: Sat, 14 Nov 2026 14:46:52 +0000
Message-ID: <587630.rc4574048400@nixpkgs.nixlore.dev>
In-Reply-To: <587630.patch.34b0c7dfb9c8@nixpkgs.nixlore.dev>
References: <587630@nixpkgs.nixlore.dev> <587630.patch.34b0c7dfb9c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587630#discussion_r4574048400
X-GitHub-Login: magicquark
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

This is more of an upstream bug in my opinion.

The use of "com.Naps2.naps2" is in accordance with the "reverse DNS" convention.

Upstream needs to set the program name to match above using "g_set_prgname".
