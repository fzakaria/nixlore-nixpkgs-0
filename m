From: "DogeTheBeast" <DogeTheBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autoswitch virtualenv init
Date: Thu, 19 Mar 2026 17:26:47 +0000
Message-ID: <501136.rc2961584101@nixpkgs.nixlore.dev>
In-Reply-To: <501136.rc2959649050@nixpkgs.nixlore.dev>
References: <501136@nixpkgs.nixlore.dev> <501136.rc2959649050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501136#discussion_r2961584101
X-GitHub-Login: DogeTheBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoswitch-virtualenv/package.nix b/pkgs/by-name/au/autoswitch-virtualenv/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  installPhase = ''
> +    install -Dm755 autoswitch_virtualenv.plugin.zsh $out/autoswitch-virtualenv.plugin.zsh
> +  '';
> +
> +  postPatch = ''
> +    substituteInPlace ./autoswitch_virtualenv.plugin.zsh \
> +      --replace "virtualenv" "${pkgs.virtualenv}/bin/virtualenv" \
> +      --replace "/usr/bin/stat" "${pkgs.coreutils}/bin/stat" \

Should this be done for all --replace instances ? I saw this #356002 and my understanding is that all of them should be --replace-fail.
