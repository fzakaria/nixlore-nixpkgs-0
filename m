From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] durdraw: init at 0.30.1
Date: Wed, 07 Oct 2026 19:06:14 +0000
Message-ID: <566366.rc4210863130@nixpkgs.nixlore.dev>
In-Reply-To: <566366.rc4209119726@nixpkgs.nixlore.dev>
References: <566366@nixpkgs.nixlore.dev> <566366.rc4209119726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566366#discussion_r4210863130
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/durdraw/package.nix b/pkgs/by-name/du/durdraw/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    (lib.makeBinPath [
> +      ansilove
> +      fastfetch
> +    ])
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 durdraw.ini -t $out/share/durdraw

I though share was for stuff that is used by other programs? On a distro using the FHS you'd usually find all the shared objects for libraries here. Why would a ini file (even an example one) ever need to be placed there?
