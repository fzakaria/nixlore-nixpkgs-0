From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macshot: init at 4.1.2
Date: Tue, 16 Jun 2026 19:31:19 +0000
Message-ID: <532264.rc3423485447@nixpkgs.nixlore.dev>
In-Reply-To: <532264.patch.92962e488825@nixpkgs.nixlore.dev>
References: <532264@nixpkgs.nixlore.dev> <532264.patch.92962e488825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532264#discussion_r3423485447
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macshot/package.nix b/pkgs/by-name/ma/macshot/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    undmg
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/Applications/macshot.app"
> +    cp -R . "$out/Applications/macshot.app"

I remember seeing some issue with `cp .`, like it copies some file containing all the envvars and bloating the runtime closure.
